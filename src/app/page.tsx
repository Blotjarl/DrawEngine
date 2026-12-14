import Image from "next/image";

export default function Home() {
  return (
    <div className="flex flex-col flex-1 items-center justify-center bg-zinc-50 font-sans dark:bg-black">
      <main className="min-h-screen flex flex-col items-center justify-center text-center">
        <div className="flex flex-col items-center gap-6 text-center sm:items-start sm:text-left">
          <h1 className="max-w-xs text-3xl font-semibold leading-10 tracking-tight text-black dark:text-zinc-50">
            Draw Engine
          </h1>
          <p className="max-w-md text-lg leading-8 text-zinc-600 dark:text-zinc-400">
            <form action = "/submit" method="POST">
              <label className="px-1" for="username">Username:</label>
              <input className="border rounded focus:outline-none focus:ring-1 px-1" type="text" id="username" name="username" placeholder="Enter your Username" required></input>
              <br></br>
              <button className="bg-gray-600 hover:bg-gray-700 text-white rounded px-2" type="submit">Submit</button>
            </form>
          </p>
        </div>
      </main>
    </div>
  );
}
