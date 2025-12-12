import React from 'react'
import { Link } from 'react-router'

const Header = () => {
  return (
    <header className='w-full py-2 bg-slate-950'>
      <nav className='w-full lg:w-[80%] mx-auto flex items-center justify-between'>

        <Link to="/" className='text-xl font-bold text-white'>
          Love Days
        </Link>

        <ul className='hidden md:flex space-x-3'>
          <li className="text-gray-600 hover:text-gray-400 transition-all duration-300 border-b border-b-transparent hover:border-b-orange-400">
            <Link to="/">Home</Link>
          </li>
          <li className="text-gray-600 hover:text-gray-400 transition-all duration-300 border-b border-b-transparent hover:border-b-orange-400">
            <Link to="/">About</Link>
          </li>
          <li className="text-gray-600 hover:text-gray-400 transition-all duration-300 border-b border-b-transparent hover:border-b-orange-400">
            <Link to="/">Services</Link>
          </li>
          <li className="text-gray-600 hover:text-gray-400 transition-all duration-300 border-b border-b-transparent hover:border-b-orange-400">
            <Link to="/">contact</Link>
          </li>
        </ul>

      </nav>
    </header>
  )
}

export default Header