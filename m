Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796026190;
	b=BXMJ/BpIf7tW3VrR7RKrmu956yEV0EpQx8dkH9iGhVZSHBw0l8XRuSJqhE3ck8GmhPDr
	 8mmhZeprxAaeJeHBFy9b/NxJNqrbnaTrJO2uVQMvAWqsJkculGeaEzv7sr+nF/n8a58qk
	 1CitfXvBI1eNvBjLnOfxORdF46s32kL2afMBWd5vvTtOUwzipxaGpsH0sD77oQKwyfZbd
	 Bm815eG4WEGSS7dZL0TIXpznALiwgIOBdSh4OlQN8Vf5ZN8JYEWfFQmTkzdlEHH3sXp3L
	 5r7dV9z1/vhvq+I/hczn1UCyxXDcwNDaHTZgtSPl4W8yI2d/tSAMEZWcLRC0gXBZ5rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796026190;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VAa7nSBiXCPsewFnm9e1OUtntFE7TOzaThY+tDAZ+xU=;
	b=I2OPkg7qKXz/Jpre0fQJkWlEE93A4nfRpN6BFHsvKlL0m4qoGgpNScmCdhgCL/OtdkCj
	 kymFFi6uW84GgRzGzBghg2aOAkmRsuV5U/R95Cb/ympHPkzeLqDaDYWKLe1au4lrnYnxP
	 B9TA3kCIK1fQiwbNXgaMgSfFVEWpGudXFZK9UXu2bAqAm573AZbqeA91+Qii8CzWpQkHT
	 K2wmB2Xz2g2kiC+yeG1iuke5stmBzebrFeELQSFDbbJzWqWTZV9eAuHRtxBcKTkKfntMK
	 uuW+L+S7BgsqYnB/wTxE8gEALvlS9nv2oHWRbD237gnYXZvyH90tdJ6zZtNCdvB0zdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IJc3ip9p;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K+KHl+N2;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25C51606A31C
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 08:09:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25C51606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IJc3ip9p;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=K+KHl+N2
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU7DesG265122
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 08:09:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VAa7nSBiXCPsewFnm9e1OUtntFE7TOzaThY+tDAZ+xU=; b=IJc3ip9p6BlphEma
	UiRQfJ5ybEYrgnxcz/uM9sAsV9WUFgd0C3AArRzykegG3aNtHj4NU+J5izi+2QO8
	FuYsfZho5cyrcTWDKygkiWrzR/hXGpYawmBBg7MWYFVWafQiDlqbJwfNv/Et/UNQ
	Gv0lB+MgJ4qgPGlXbB4chxgstak6xFn9XFoeNk22AjuTQxKVH9Ax2cg8WytoaV8u
	WHGjlmRiBj0Wn1oN2/dBxDwrD1NmvwwWiGPiQc7y6xOsdKv4IuyAlmxF+cnpJ0BV
	QikF2mPLpnpb6Z01zzb8rgxWwWOe1al9JuA/pc3EPw5B2vbvUxMXZ7k+RlBb03nH
	/4g2SA==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j94jrg6hm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 08:09:48 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f03a137f6aso87075395ad.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 00:09:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796026188; x=1796630988; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VAa7nSBiXCPsewFnm9e1OUtntFE7TOzaThY+tDAZ+xU=;
        b=K+KHl+N2b1bwPFERo/M+QfEnzwEbx9FDMPLq3HZD8NJ9xqZ0tEZT2c9f1hBR5RSg3x
         kFiACyIyxgo6Mf2r0dfUdp3Vy3W/8k5Zd8rE1CY1utlDJg9NCQyAVikw9fg5IMkzzXlP
         KH2Z63qhmXzVZVf+RKI0nv0DysDgwolyLaOjB157qZSbFIW6JBYHg3AT6XEn8e7enVCU
         fk40pDkWh6/abrE4z/CHNNAhgY22HbuZeS4FuXrGPdAvNRTKFhoF1uxG6txWevvQsGll
         1lFx5RqA1UNRLnrNOzk5g4LIEnu6SVpgOEioZoyYVsY/Szuner8+KLLKF4Fcl8BpVSkn
         H/eQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796026188; x=1796630988;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VAa7nSBiXCPsewFnm9e1OUtntFE7TOzaThY+tDAZ+xU=;
        b=0JlUNd5h3l1r7lMzN69er+Cned1ZO4TtPNC+NrxXT+wkSf7fWuTOQE7Uw6AZd978WH
         I3JI8Emxav4tEFU+stw7kUrrab+uACe3Y5YxcKJ6+WBo2kue+cJy4fUoaL99eGyq+UoH
         ktltaTYYBYO9G72ciC1iwd2b6YbOOWRwE+0LbG4vSjn+NDkTQWujiiGnY0JUW2PmBbzn
         BoUo8oBl43UXVDqYDJgqkyBRNw8coHpjjmGzpoH/pMcYGPnLoH3TxTDVcjmqCcZvhm1+
         bMviZfFfVXIe7seY+mS6vYnL+G9et5t30pkcMaVIMQlcm1bjQVzdJRVoQQs2VWZLZned
         r5UQ==
X-Forwarded-Encrypted: i=1; AL+hErFMaWfxllIbgUErlXdBdh/OSywCo4Bn3QDbTK2hHdl8DPVCE81bMCsFw79RNaTaAwLtgrj9xNF5GScX2Frf@vger.kernel.org
X-Gm-Message-State: APuU4Z914gk/Y9n+w/KXpklQRi/UgYfLq8k5WEt2O2ziEhnYdIE/T9H8
	LFSrBW709imNKGhVB1Hnhko3nppIzIFEbngm8uvoJ55Kg2wtIXD3SR3y4dhAedQ6U6DV7EbIye5
	4xWbtsP2rP0RIGpw2B8viq+rYevzOfvrdVBRkxO61WPSKdNnH+MpxcDsq+8rmfTOKlH6C
X-Gm-Gg: AZFdTZc7cJhk+KiNRP+fZeEONlxTXZu3SwSKr8fDe6LSjVnATfH4yNMgtQP+MfqRNbL
	EqNf6OC+9AtiTthh/hMb/MyV9ZeaqmX88lb6RoHKqpVW/ItyMJPWRcY/OT9ol28cl4N1Ok6V4Jy
	Lpad8siVdQPoYFgAWclI3MFrQm3LmyAkJ7lAJjXOkt+vzl+ECknR2dbbup9p181i9JkW61uOmQz
	Q7zLZYlSSSD2Z4iYnQpA6O7JfiaR1XzZYXchF0U7z5nqJXAB4Kg1zNsH6LbsCftOj4X1kth5brG
	TtVwparpgL9u5zoI+6AEzcOyoxIDUO7CYFefWjtjL65HuX+FE371Xni2aph6I1pDzbq9zZpel15
	zAwlTefotNqwIWoJiTI3bHRjxAIte6eSgIN+oO3E7Yi5D5ybZrjZEjsKzHuYLGa6G7hFtD/I3tg
	x/vg==
X-Received: by 2002:a17:903:2b0f:b0:2e9:3ec9:5ad7 with SMTP id d9443c01a7336-2f03f18ad81mr335444305ad.39.1796026187569;
        Mon, 30 Nov 2026 00:09:47 -0800 (PST)
X-Received: by 2002:a17:903:2b0f:b0:2e9:3ec9:5ad7 with SMTP id d9443c01a7336-2f03f18ad81mr335444095ad.39.1796026187096;
        Mon, 30 Nov 2026 00:09:47 -0800 (PST)
Received: from [10.219.56.59] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03ee848c1sm160332745ad.10.2026.11.30.00.09.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 00:09:46 -0800 (PST)
Message-ID: <aaed1345-55f9-46b0-bb23-becf74acd745@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 13:39:42 +0530
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] misc: fastrpc: make put_work scheduling lock-free
To: Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>,
        Srinivas Kandagatla <srini@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Anandu Krishnan E <anandu.e@oss.qualcomm.com>
Cc: Bharath Kumar <bkumar@qti.qualcomm.com>,
        Chenna Kesava Raju <chennak@qti.qualcomm.com>,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        stable@vger.kernel.org
References: <20261127-fix-put-work-irq-deadlock-v1-1-3aa66fe4f2c9@oss.qualcomm.com>
Content-Language: en-US
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
In-Reply-To: <20261127-fix-put-work-irq-deadlock-v1-1-3aa66fe4f2c9@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzMiBTYWx0ZWRfX6irZJdtR0WCj
 3AW6BjZPbr2/L/wJpx681dI50+X9Y3XRXk/X/5s2gf14XYQb7Catt+BSuAlcwwStQbxE6CoWRa8
 PCJ772qzTFTE3qYj8Vmx4wPi5oD5fXSX/WJRqaw/vNOqEYhp4vbI7XRPXtEefKEPNKLcu3R3KD7
 7QfMDDk6RPV0g9a07DW+FipN0ZRHOmZdCTtkAWGL4H3HI9wifYq58GT9bwU08hcWEEHuf6GR9Bi
 HVWhzqIwrZM/UrWT34uPgRe/FauGh9vvrZM5orM/NMa6ik7zJP4WVFzg2EwcqUzD/SlzaAbLcJx
 g3o0tbVvsgO/Ons7hJHg+WH+IrjYE5/kt32fRBhAxMSfTRI9TM2tkMXKWFbJPIvWmW3n5XDSlol
 60o9FfOx4rk4nM708jUEzWcq6Fx5sv3o+IrLuQgan5NX4Z2SPrSFJyht1QyrdXloTjyULztxLic
 22rDCJa+dzEOeURS9ew==
X-Proofpoint-ORIG-GUID: uHBmgo-86W1dgqPXhpQCcqLNzVRhoFNX
X-Proofpoint-GUID: uHBmgo-86W1dgqPXhpQCcqLNzVRhoFNX
X-Authority-Analysis: v=2.4 cv=NepzRGD4 c=1 sm=1 tr=0 ts=6b0d2f4c cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=nuBZ55paaMCq4FNzAmAA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzMiBTYWx0ZWRfX0O6zom9sx2QQ
 DyOxBzA0gZEfcZrumc+apC2BjGMJOvgE7Zi0uLeElAgDWDNCwNXmdDyyJGLjZfBxviLba7Zy5oc
 9TOT+rwFaDGDFfX+YiDGsaNBY0JGLOM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0
 priorityscore=1501 suspectscore=0 clxscore=1015 adultscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300032

On 27-11-2026 15:34, Vinayak Katoch wrote:
> fastrpc_context_schedule_put_work() guards the once-only schedule_work()
> with fl->lock. That helper is called from fastrpc_rpmsg_callback(), which
> runs in hard-IRQ context on the glink rx interrupt, while every other
> user of fl->lock takes it with a plain spin_lock() in process context
> with interrupts enabled.
> 
> If the glink interrupt fires on a CPU that is already holding fl->lock,
> for example fastrpc_context_put_wq() -> fastrpc_context_free() or
> fastrpc_free_map() running in a kworker on that CPU, the handler spins
> on the lock the interrupted code holds. The holder can never run again,
> so the CPU hangs with interrupts masked, an RCU stall is reported for
> it, and the system is eventually reset by the watchdog. It is easy to
> hit because schedule_work() queues onto the local CPU's worker pool, so
> the worker that takes fl->lock tends to run on the very CPU that
> receives the glink interrupt.
> 
> The same helper is also called by fastrpc_notify_users() while it holds
> user->lock, and ctx->fl == user, so a context left on fl->pending or
> fl->interrupted when the channel is removed deadlocks on the same lock
> there too.
> 
> The flag is only used to make sure put_work is queued once, so no lock
> is needed. Turn it into an atomic_t and claim it with atomic_xchg().
> Whichever caller sees the old value 0 queues the work; any later or
> racing caller sees 1 and does nothing. This makes the helper safe from
> hard-IRQ context and with fl->lock already held.
> 
> Fixes: 3f645f6884b5 ("misc: fastrpc: fix context leak and hang on signal-interrupted invoke")
> Cc: stable@vger.kernel.org
> Signed-off-by: Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>

Reviewed-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
