Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798708923;
	b=HczFjUgceAHfjCWC6786cAYov96aSH5ydZQ4hjm61e8N2J4pKsEG+sDD4RTQzGfChG5K
	 8/tZS7vauMCCbTfm7VAWY4mchUEtGH2ctBGBUepF33cKhuRle+qO+ovO2hn4/QFnVmTbc
	 j38MhV4WO6l29uz5kqbflVmG9m+WkX6FK2qOAcCx+Zi0BegN085dTUVCo/b4rYKgakTGc
	 kd1Ff5dU+BQsOoZuy5W33/Qi6GLFZhNgyoViSvXXS0WNPSc8a5Yh6p4MQUsGI6Fh1m7yr
	 /Hc6vBh9wYpgT7P2Bdw2mu2xlXTeWw0ftFTyVGCS+2Y+d2aIqKkW6RJUweZyuRuJmmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798708923;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=WKc3t9WoJ9uCmHB93j+SdNmoizats8djW7bp80MkCik=;
	b=iT1A3AK3N5e2DUJtzbDBwohElhmcIYCbgfQJ9Y449olsoJkfNfLPe3BG4+RJK38V5oD+
	 7eGLUeXS5GFyXZXeT3LKU5lizuS8MJH4x3tgo2f04N+ncL05/+pDS1vm5ZyuuWUN7NP1X
	 k2EarqFxSgMJHBBO55y2vHY83CoK/12c6yW55z5veT0mDxPRB1hTLbQlfOR3hV7iAef7W
	 DLC8oDO/lr7bIMLa/1V0BJldpYAjoxcvu7wLqRakPIWjmBR+9MMn/J/bMGRsGWAAbh7qD
	 ctQWfVFxH5TY3G4R8zy8W12IJ+/DjMrJixQsCESFWplXrSfZlGyMX0tkkcpRgDckHOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Qr6WqWl+;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=acnUOLUB;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36A9B606A68B
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 09:22:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36A9B606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Qr6WqWl+;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=acnUOLUB
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV5tnou3361347
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 09:22:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=WKc3t9WoJ9uCmHB93j+SdNmo
	izats8djW7bp80MkCik=; b=Qr6WqWl+b7gGjQcBEcdb8dRcRETclaTYdIpFfrA8
	YMe6YqdKeRuAyzrODuCd9fMuiw98IENezFbEfzKt75o6wVv4GVcR+cealQd0cunV
	AjTkO6DCDdF8w/DDAefF2A6DEYI/1gf1cGkaNb0sktAWcgVCFOqg1/huHLvSydCc
	qIbtIPGMCKhUstqwoOgtoWLWs0jRAazuQi7rFHbaZr8X7mU38kjJtpXpvKoCnwnT
	T+IsmQrX69BiudUJMLGYLOf8FokUPq3kKylG3DjaKb6Rkeot+9b/5V1XxFeYp4gV
	SLJRt2btVORtF7U1r/VuIr/nvlHmAB/zfBevJVuDU1EpQA==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwdu40vrw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 09:22:02 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f72c98ec39so75153505ad.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 01:22:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798708922; x=1799313722; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WKc3t9WoJ9uCmHB93j+SdNmoizats8djW7bp80MkCik=;
        b=acnUOLUB5PX3TiOB88cuA9ldMvqmEi9KCItKcAoN/omylok1MA06OBVZy/MZF/3pbV
         o/WoMt2SdXNakz1+VMbXA0C/UtmLirESfevRLVS0olwRuNjTTkFF/6dxtLhkE+sUo2mg
         3GOT/FoDWNeCD6mj/xZMS9K/HFIa6vzL1E/lqMG4LulRyNwAG6AlCwiIkj7dO9SQmCI6
         Hgd5uHRXH38N9XJcmEUcyO6ujDcLZ4tYaF9p2cFDvi2meAmMxl2omUYOwjP0DU+5QnaW
         LR5h7rY2n+lt3ueGnbgM9GyRALvbI8Ey3kPYeFgDGCvX+jfZy2Cs6kNJZz4oOkeFp7fS
         3hQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798708922; x=1799313722;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WKc3t9WoJ9uCmHB93j+SdNmoizats8djW7bp80MkCik=;
        b=xe0J65wL7folOxc4LIP2aLOGpJ0tA+Y4AM0OeyyO+eRPUMegb6a67wcf+TzViEMSm3
         FjDYXMM8oiP1OFamyr81CBa1R9tqY3tf8B28UZ2/IAJVGFIM0PNQmyGhfeVSqNLOCd7O
         Jixd5MAQKAU1qYXuKDh8DNFV+6Ut4N8K7mx2Yr5pL4Pd45nmi7pv+TOXxlz8wKnpXvzC
         bhhiI6fWDIQdjExQVDfwNPCW7EwCsHNOaOcHzD6Th2gh6uEUZ7vgBf1bChHeQ4aNCo5X
         DTWvqG6VI2VQfDW70wD174MfnRnVMjATbQrw2w0cAC5KDs9dZAU3VRvbJB52XOfWNcuv
         y9Sw==
X-Forwarded-Encrypted: i=1; AL+hErEuifx1IpnDoC7YykRfHTHjklz7XrE7uyXqnC34oBGHTEwr4RilIgq/64aUrYHnH9+ZXxnrQcCqyJjELlax@vger.kernel.org
X-Gm-Message-State: AB4q+uFGKwOh8sNgwnhWLU5BwWvsFgBLwJXU0cmEXtxkMfZUZeR9laYX
	a5hl0sgNRlShNVtvP3ywcE3Tiew9O9F9T8DS/Ys5jorRfiHgTEmC4k+/EvUO8pYMY8B2SwwktEz
	XM6ZOy/gGkTvURCYETKY2xEHAXQ0PK1dJ/ogh7pJ6Cm4CSD9AaxiRdOGtWbvjf2pHUppe
X-Gm-Gg: AZFdTZfqMjvBfSOj1UmoCWQKKQhecMyv7c/f4p6QCbjOrVL7e1vpUnsQKY20Y7FKDPV
	iTRcZy218OepBoD/K8GlA8mjXL9fF8Q4x2m3o47DJOh7BrgQWMm+BZsvsqJIt185I+N6tXzJoO1
	YiEMEN8twn0Oc89xpeBfuHVJBy6STkRr5h6Z11ioadLm2AoNsLTmx43z5CFXO151P6OD7tM5pYs
	t+M72WdIvr0xZdg33BofBEg7uQ0+BuJgsFVa8K50zt1eAMW01S6KVEkGErlSzAmmghxezweeFi1
	3mbnJl83GG0pdhf/ba62vPIP6tAhVrixOOiqLd2V7GQG4brVUFSYPObrSSzeQsxyHNiXH6uxQKA
	FrxT1wA97toNLAn7UdOX53bK9AqFAfSCRPkpEgwquqc6lMjqi9jJ/XoBeVyDQOdT+4JGm7tosar
	MHOS77lKu3H9ZVDpgHFniAnMk=
X-Received: by 2002:a17:903:46c8:b0:2f7:61a8:24ef with SMTP id d9443c01a7336-2f7722fc8b7mr249429485ad.15.1798708921517;
        Thu, 31 Dec 2026 01:22:01 -0800 (PST)
X-Received: by 2002:a17:903:46c8:b0:2f7:61a8:24ef with SMTP id d9443c01a7336-2f7722fc8b7mr249429235ad.15.1798708920925;
        Thu, 31 Dec 2026 01:22:00 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.na.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7165f8cd7sm233218595ad.53.2026.12.31.01.21.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 01:22:00 -0800 (PST)
Date: Thu, 31 Dec 2026 17:21:55 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>
Cc: Vinod Koul <vkoul@kernel.org>, Srinivas Kandagatla <srini@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH] soundwire: qcom: Stop accessing the controller while the
 audio DSP is down
Message-ID: <azYes4WzOgpAWiQq@QCOM-aGQu4IUr3Y.na.qualcomm.com>
References: <20261216135802.243329-1-shengchao.guo@oss.qualcomm.com>
 <8202d8fd-763a-491d-9f95-a2d19d544440@linux.dev>
 <ayOHvwHYorjE2Ykm@QCOM-aGQu4IUr3Y>
 <9e2ac5ef-0453-43dd-8f66-26f49e539181@linux.dev>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <9e2ac5ef-0453-43dd-8f66-26f49e539181@linux.dev>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAzNyBTYWx0ZWRfX7RZG0qB8pngL
 DUDh/0jcDGQ9bt4D2CVmpV1EoWMTpIDOCmbt5xaprMQMdpF0jlxVS+y1dnR3/pk0Qqz24bhf9Bk
 FAamsZxz4UnBNjqLmFKraWA8KffeggY=
X-Proofpoint-GUID: JHUJrjdZ6Mf-7vYGAS-w5kzDyPjEqFGg
X-Authority-Analysis: v=2.4 cv=dPYzC+Zb c=1 sm=1 tr=0 ts=6b361eba cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=aNesyfuzsFiVYmhfdvYA:9 a=CjuIK1q_8ugA:10 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAzNyBTYWx0ZWRfXwSnNsPGg9fE7
 iw1cBgQHf/QHjyQCXHOt3hailkxQYYIkbREcPaMqaaikZ8rikDaXJYAL26x+mb7Tqf5kxY9Wn3s
 XPKencFNBMgV+Lo3dCx7D/kMBrB9jEeaUwmCz6UdYomXr7qgPcSQPU6ppAMxyJ75pWRdYTVVD5y
 5aJKzQwKW/v0Ap848FJn5pQ6Q6SDDrzFAF4WY2BN13KXCbKSFg/FkN5n6NPpc11BX8Lny57mA48
 LCiWWGzA19/srZgGQPwckXHjTHvVMiQQstLxLIv+P8/bNNC95dbLa7MqpfL8TeUcgiDgsOndhYE
 ICBssNZr6lD8t0Y8ChLEtALoo6wsHDnnKk0A2LsJnxu0S7J1YxK2d+j7W2PdXIlJ3dJfIHBjZjR
 yIwAdHnFOcWlUVKwmftSxAkOPIr2wq6VOLcB5ex1LHR7SOhlGzOtJzlQhuxujww2wSoXGfhkw9g
 DiyiVJ62OHGPXb0zbRQ==
X-Proofpoint-ORIG-GUID: JHUJrjdZ6Mf-7vYGAS-w5kzDyPjEqFGg
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_02,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 impostorscore=0 phishscore=0 adultscore=0 bulkscore=0
 malwarescore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310037

On Thu, Dec 17, 2026 at 11:20:00AM +0100, Pierre-Louis Bossart wrote:

[...]

> > Preventing it is the point, and the runtime PM reference does that for
> > the access that resets the machine today, the one in runtime suspend.
> > The check on register access is for the crash case: there, the DSP is
> > already gone at QCOM_SSR_BEFORE_SHUTDOWN, and the stream teardown that
> > follows when the sound card goes away still disables and deprepares the
> > stream, which transfers on the bus. Failing those transfers is the only
> > safe option, and the teardown carries on regardless, as the card is
> > being removed. I'll document it as that in v2.
> 
> Yeah but the entire stream state machine assumes the hardware is
> functional. It doesn't make sense to disable/deprepare a stream if the
> hardware is gone already. Somehow you need a kill switch for the whole
> SoundWire bus/streams, where you only deal with clock/power usage. On
> restart you assume that it's a hardware/bus reset and work from there.

Agreed, that's a better structure than threading the restart through
runtime PM. Let me give the hardware background first, as it's what
made v1 look the way it does.

The SoundWire controllers on these SoCs sit in the LPASS, and their
clock comes from the WSA macro, which gets its own clock from the audio
DSP: the DSP turns the LPASS clocks on and off on request of the
kernel, through the q6prm service. When the DSP stops or crashes, those
requests are dropped, and once it is running again, q6prm makes them
again when its service comes back, a little over 100 ms after remoteproc
reports the DSP up in my traces. Until then the controller has no
clock, and any access to its registers hard resets the SoC, without a
kernel message. I hit that both while the DSP was down and in the
window after it was back.

So the two notifications remoteproc gives are both at the wrong time
for a restart: QCOM_SSR_BEFORE_SHUTDOWN comes before the DSP stops, but
after it is already gone on a crash, and QCOM_SSR_AFTER_POWERUP comes
too early to touch the hardware. v1 worked around the latter by
restarting the bus on the next runtime resume, whose clock enable only
succeeds once the clocks are back. That is where the state variables
and the suspend come from, and I agree it's fragile: it doesn't recover
a bus that stays active across a restart either.

For v2, I'd do what you suggest:

 - On power-down, a kill switch: from then on nothing on the bus is
   accessed, the streams are torn down without bus transactions, the
   peripherals are marked unattached, and the controller only drops its
   interrupt and clock.

 - On power-up, a complete bus restart, as after a hardware reset:
   initialize the controller and let the peripherals attach and be
   enumerated again. To do that at the right time, I'd add a
   notification from q6prm for when the LPASS clocks are available
   again, rather than using QCOM_SSR_AFTER_POWERUP.

For the kill switch, I don't think the SoundWire core can currently
take a bus down without bus transactions, as the stream state machine
assumes working hardware, as you say. Would you prefer that in the
core, e.g. a way for a manager to mark its bus dead so that stream
operations complete without touching it, and to start it again from
reset, or kept in the qcom driver?

> > This is the sequence the qcom driver already uses: the controller
> > enumerates in hardware, and the driver passes the result to the core
> > with sdw_handle_slave_status(), in probe, in the interrupt handler, and
> > in runtime resume for buses without clock stop. The patch reuses it for
> > a bus that was reset. A core helper for re-enumerating after a manager
> > reset would be cleaner, and I'm happy to look at one, but it would also
> > change the existing callers.
> Humm, not sure what enumeration means for a controller. The enumeration
> sequence is defined in the SoundWire spec only for peripherals.

Sorry, that was sloppy wording. I meant the peripherals: the controller
has a hardware enumerator that reads the device IDs of the attaching
peripherals and assigns their device numbers, and the driver then
passes the result to the core with sdw_handle_slave_status().

Shawn
