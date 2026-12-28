Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798447424;
	b=VsqS+raknHAVgD0LN0nGfhRVAX3wydpUk2vw7lOm8HG7wAs37JMsHiG0dhv2sROhpyIk
	 0eX+X5gbmTR19VL/p9itI9pJzf79dG+c3+TIkJfTpmCYsNnCDSgx4kJEmAMuc5EC5v5Ix
	 2TyS8JONNZSVHVaypH9yUM8M3QpxysiYBzncN4SfJzWju0cohvB6muoh/d8Uq17DelAxQ
	 wvdwRDJnVRfvXqmt+tExqB7WdIBJljaXbhbnHcYZ5wdn3lEspowEhAt9RXw5PYNyZuWuS
	 gqbxTgoTJ++xUmj3GdYYOS4A3MqrMfo6Ee6BItGqvgMNX7nUGi8e5e+U7BXwsv50saQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798447424;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hnf4kfeYCS85yuIh5gcnClaorYnft33FJdnxKf3L/vo=;
	b=p+lSjHInvxrqVIterzgUJTvPGhjNPe/Y9Bil6YwV09iaFAZyr9bW7qwKY7+N+mDLTQDQ
	 e5sRylWIe+1AuvtsThxsla4GfeyU0+fc8k7srpFW5eceNyczR7wAmWvxGmatFSWgwa4hK
	 DXj0NUvrQoVN/VU/RvHNq9gshEHnJmcJauTPiRA01OfXDKa3MhjigTF9XhzsTmPm3zJ7N
	 shUl4JKP9XB1P9zEQKAiaFVps4EePNCC/k4Tuvw3aY0jprz2eD/F/p58Fzbfs3QYA+L/m
	 9yrrJR+ykYcIC9/Qw7AJnettKChv1eZ1Or7VDF/pl+oLz4re/SOPrdVw5OD/ySO4xyA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="vEim/Cw3";
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5256606A31F
	for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 08:43:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5256606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vEim/Cw3
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c566eb60272so792959066b.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 28 Dec 2026 00:43:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798447422; x=1799052222; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=hnf4kfeYCS85yuIh5gcnClaorYnft33FJdnxKf3L/vo=;
        b=vEim/Cw391xATK+f2Ei2OZDt3W8lYyk+KMuF1w2AAoFASV4zH5GYC1zx0KSOfCUalm
         Mh+kw6n594sv1KktNJjHros4yKib+7yniJl6MLY3baOZBq/57xU/B3N4JZcwz9tRGh/1
         PUW/0SFA8K+2zgqpuad9154/VnrLIVX7CzTpDZW8zgjJC9uZIPG9Xc6lVOfPKLEmjP1v
         foYZSyuNWtWJfzXPrLcq3KEa98hsSd2JoOXWj6TYuVFGEBRtr0yg7uFXdoDXNTuMDh2N
         QilmE5XM37tp9+fvuyNl10oiMb1MIwFgAIZOLgU8XPIru8tCkpBz9hZvp7BKTKMPJ+ua
         unwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798447422; x=1799052222;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hnf4kfeYCS85yuIh5gcnClaorYnft33FJdnxKf3L/vo=;
        b=EyrxfuLn4GqJKdrqc7xsLTC4l3XGh8IXd+iBQuWqB/T/qKoGkGCdreePaJav4lTUOx
         zHww0KbIGpLd6tQOSqBco21Iu0baOML0/eXU1o0h2TR9TkBc6huaUkP0UaXJ3twTKO3b
         Imq+bIGfAf4+aMUdcPalXoy87AC1yQ13SUJPHNPqge9odK+4CV/Xpl0VDwh41uSDNuPu
         68Eqy1sbHsdkRq8GL7DuGCnnpYnu1sviXKew2IiiJsZ/Xua68Kjd0AekLSkVRZ1k3d0C
         xMfpJxqjGA0gduizQ7N1ZL5IxndOWcQ9OnPMpoONI/rwciuwQdV40lOmOTd9+2tcgKWN
         Sm2Q==
X-Forwarded-Encrypted: i=1; AL+hErFgMZBbT3SlLYuSS+OPSjtOdj4ck/dFJoqHInjOw6ZCpTlP/OlZfvO1Zp032pHUSpLKjDTmmf7wokIwjahd@vger.kernel.org
X-Gm-Message-State: AB4q+uHsZ2z555yaYqylIHFOuzit2eOcldXQ7MdBCHqfaXtq3tXTQbbb
	gerlALuoAqWYA5xnvKEhdUcv9SHUbQUBOV3ZClPx7Fr1FZjBXxA0RJce
X-Gm-Gg: AZFdTZcSqknlj/OcGxfz0agKrIUzFFWgD+y91AhAjwi05VMYMOmmj6u5aZWumFtvfBH
	pWRVN/+ilAbkeEWoTex+ArkVjS2auiargd454yuc+HiVeUc+fP8VKWI2H3mj1ZBkipRH2O8t6qQ
	VHR3AoVvJeXyn3fPJgw8rpBUSTwzGVuFy5ou6ISNRCMrIPCEvPFm2Z+R9Hy3Wp/2UdM5NgFH+Jz
	aDrmZdb6OYHVST4NGaxme5kBdnfMDVjCTB89qHNG6bzo5/y51zRHMmBJvKpXKaoX77E9WI4sR5X
	00ubAckJlNwkl5d3iPtCWs54PhlCIMMn7A/LNQ3WjUlIbGR0w5KddMVrJx0KxTt1a06cmumjTQj
	NIiljd5yhsT+GEAplKOeYI2em5H63uAXyhRyaN8v2ZHNXiCl/Dm5bEn8y2KTIjb3jJ/jvl21uw4
	boQ/dFsIO/NWhzcu1Sd47U4tiWUDl6DI+9eCysc7eE/1xupQ+kjiDpoeljmTnPSlci6xMzVuv3L
	swpmOI0TDP+lAw3xQ0ncs6GNzBbjyY6oc+6HxFr70v7iClSfTYy4wNB1VFpgaaTInZpf6FWrHqc
	fNtNKLsU0+MvDAEM3Z/rih3xippzW27+apnKYwzJs8ejUU0Cr6f0/SWpRQ1+/dQS9OtU155Cx1z
	AJ2uajA==
X-Received: by 2002:a17:907:60ce:b0:c51:cbde:cbd7 with SMTP id a640c23a62f3a-c59ea7d3b79mr1055242566b.17.1798447422032;
        Mon, 28 Dec 2026 00:43:42 -0800 (PST)
Received: from [127.0.0.1] ([188.0.140.52])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5ca689sm766621166b.28.2026.12.28.00.43.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 00:43:40 -0800 (PST)
From: Vladislav Poplavskiy <vladislav.poplavskiy2004@gmail.com>
To: Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	linux-usb@vger.kernel.org,
	linux-arm-msm@vger.kernel.org
Subject: [PATCH v5 0/5] usb: typec: qcom-pmic-typec: fix Hard Reset recovery and support wakeup
Date: Mon, 28 Dec 2026 13:43:31 +0500
Message-ID: <20261228084245.50421-1-vladislav.poplavskiy2004@gmail.com>
X-Mailer: git-send-email 2.50.1
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

If I plug a charger into a suspended Xiaomi Pad 6, it sometimes stays
at 5 V until I unplug it and try again. When TCPM tries to recover, the
PM8150B sends a Cable Reset instead of a Hard Reset.

Patches 1 and 2 fix the Hard Reset itself. Patches 3 and 4 restart the
PD PHY for the next session. Patch 5 handles cable changes during
suspend and leaves wakeup off by default.

This applies on top of the CC debounce series:
https://lore.kernel.org/r/20261228084245.30213-1-vladislav.poplavskiy2004@gmail.com

Changes since v4:
- 1/5, 2/5: No change.
- 3/5: New, split out of v4 3/4. Start the PHY before the port, so
  the "started" flag isn't needed (Bryan O'Donoghue).
- 4/5: Turn the PHY off and on with RX instead of adding a separate
  reset. This drops rx_on and the mutex (Bryan O'Donoghue).
- 5/5: Disable the port interrupts during suspend and let the PM core
  arm the wake interrupt. This drops all three flags (Bryan O'Donoghue).
  Only attach-detach wakes the tablet now. Replay a cable change that
  arrives before the interrupt is armed. Drop the 5 second wakeup event.

I tested this on a Xiaomi Pad 6 running 7.3.8. On linux-next I only
built it.

- I used a test module to stretch the gap before the wake interrupt is
  armed from 0.2 to 5.4 seconds. Three cable changes in that gap
  aborted the suspend. Without the noirq callbacks, all four changes
  in the same gap went unnoticed until the RTC alarm.
- Three more cable changes woke the tablet from s2idle. An Apple 30 W
  adapter negotiated 9 V after every plug.
- With wakeup disabled, the tablet slept until the RTC alarm. TCPM then
  sent a Hard Reset and the port reached 9 V.
- With a USB-C hub, both power role swaps to the charger worked, and
  the hub came up at 9 V in both cable orientations.

The build I tested still had the 5 second wakeup event in the interrupt
handler. The handler didn't run after four of the six cable changes, and
the port still recovered.

I haven't tested a Soft Reset or a charger without USB PD.

v4: https://lore.kernel.org/r/20261217064441.54496-1-vladislav.poplavskiy2004@gmail.com
