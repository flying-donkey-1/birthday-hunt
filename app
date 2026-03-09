import { useState } from "react";
import { Card, CardContent } from "@/components/ui/card";
import { Button } from "@/components/ui/button";

const stages = [
  {
    riddle: "🎂 Stage 1: I have keys but no locks, space but no room. You use me every day to talk to friends online. What am I?",
    answer: "keyboard",
  },
  {
    riddle: "🎁 Stage 2: I go up and down but never move. You walk on me in buildings. What am I?",
    answer: "stairs",
  },
  {
    riddle: "🔥 Stage 3: I get wetter the more I dry. What am I?",
    answer: "towel",
  },
];

export default function BirthdayHunt() {
  const [stage, setStage] = useState(0);
  const [input, setInput] = useState("");
  const [message, setMessage] = useState("");

  const checkAnswer = () => {
    if (input.toLowerCase().trim() === stages[stage].answer) {
      if (stage + 1 < stages.length) {
        setStage(stage + 1);
        setInput("");
        setMessage("✅ Correct! Moving to the next stage...");
      } else {
        setMessage("🎉 YOU WON! Your final clue: Check under the birthday cake!");
      }
    } else {
      setMessage("❌ Not quite! Try again.");
    }
  };

  return (
    <div className="min-h-screen flex items-center justify-center bg-gradient-to-br from-yellow-200 via-pink-200 to-purple-200 p-6">
      <Card className="max-w-xl w-full rounded-2xl shadow-xl">
        <CardContent className="p-6 text-center space-y-4">
          <h1 className="text-3xl font-bold">🎥 MrBeast Style Birthday Hunt</h1>
          <p className="text-lg">{stages[stage].riddle}</p>

          <input
            className="border rounded-xl p-2 w-full text-center"
            placeholder="Type your answer here"
            value={input}
            onChange={(e) => setInput(e.target.value)}
          />

          <Button onClick={checkAnswer} className="w-full">Submit Answer</Button>

          {message && <p className="font-medium">{message}</p>}
        </CardContent>
      </Card>
    </div>
  );
}
