import { createContext, useContext, useEffect, useState } from "react";
import { AxiosClient } from "../config/axiosClient";

export const mainContext = createContext({
    roses: [],
    fetchAllRose() { }
})

export const useMainContext = () => useContext(mainContext)

export const MainContextProvider = ({ children }) => {

    const [roses, setRoses] = useState([])

    const fetchAllRose = async () => {
        try {
            const response = await AxiosClient.get("/rose/get-roses")

            const data = await response.data
            setRoses(data.roses)
        } catch (error) {
            console.error(error);

        }
    }

    

    useEffect(() => {
        fetchAllRose()
    }, [])

    return (
        <mainContext.Provider value={{ roses, fetchAllRose }}>
            {children}
        </mainContext.Provider>
    )
}