Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798703236;
	b=ven9jOAy585cuHcLC0exGaQ2clVOgnikuxyFeXwCYg2//6tgKIBINAHb24u+UMvMmQ90
	 H3MbwE/qsjKWae5bUue3F+MNB82E2xI0P6LC1CR8caGYi43KwcUWbbz+sl1FzXv+jvqyI
	 RUxHfBboPzvJOvNOmYeNAcZO+pcOUvNwp99FdcYuE0FafV3L+/ehivztIXcTskCgjiH5l
	 ZmA1WR9ygvKaDYpfGQ6Ti7aKqjEoiBlvERMN17/fZHbi0+AOA3ZYXATcvGGwTPNq0u6qf
	 JRSRN6mxYBNTeVHj57aBQayN9LE1nOFB+B2DAhmJJGm2BuUR3ieURqjNGFjp6r8KOaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798703236;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=iU/jXJX7Szd2GhZmBy29uUdYyz8NluzLlmPT+jUHAi0=;
	b=JUbpanN2OBFkKjMPepQ7iQzqBvFRkqCO9dvUuXz+Yd759EJTgCpQkBn3hbdCfQ1TE53Y
	 rCawOsWsE1lGLlJrlDNqVKnxrQueh49Orj9rx6Vhl3gFRMn6T6RH2XMXS4jOQO9GhNlmq
	 omWC+Q+0m3mrB5cSxJVEy7JpzxH7rmWarfhQ7p1HBNf4iRUVGZtjPw5MD5rG+D501O5Yf
	 UZVC4S23LMlGBqvqfwuMD5QJl7/20vLgGb3DgO3aJcNbhL/41n/pj3gTefYpDib6pkiA2
	 1ayCeqfw+edmbV1YM7lVkkmIzaz2qYiNBml1Av/w+SjqJ17Ws6P7Z6qkmUrWWVsCuLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F+tdxEB4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TLFtg+ZL;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D090606A683
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 07:47:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D090606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F+tdxEB4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TLFtg+ZL
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV5uEZk1295450
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 07:47:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=iU/jXJX7Szd2GhZmBy29uUdY
	yz8NluzLlmPT+jUHAi0=; b=F+tdxEB4hhnTHHdk7rk8lMpqzXsz6jZRu/3VLWuu
	XUkLYX3g9KnU1AwVsvSQwzIya5qugoTs/7Coyrf4S0SlGO4SJwzNfHFQNhMXpnfK
	MkGly1wwNlNCXDO6m60WLr2kWr1FXypYKNO6pmOKmWpBdZDwguEpNWndeQyv8tKQ
	MZb7RairkpqpR08L0/G+pdyhvOwzPuYAQQa+NbUHZ8fthzOOtcP7srgcJbrq13Sg
	UzSYIrJxp3foivPbevKvMaeNRT842/Pbst8SZx+WQQgmw+LTD54ZGebL6lkU+Dk0
	X1EJKBwcYJYvH2zDVkz+ds/75REs3gkaSJCAneffzJkr/g==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwcbfgv9w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 07:47:08 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f7a4f1caddso41916395ad.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 23:47:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798703228; x=1799308028; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=iU/jXJX7Szd2GhZmBy29uUdYyz8NluzLlmPT+jUHAi0=;
        b=TLFtg+ZLrvVT2fHcIHP2mcXP2s1EGqL4epu1vGGlkisgoPgEwhRi9JE7SJIsZgP3su
         Tjy07l/Lw9F6qy1TFkn5ips2zvBLXGdXQOZEujQ0r3TNWFPrmsrh7v6JAxk/gtA2MWFb
         HpZ6FE8zCInMby1n3BiJtHjcXqQYmf8aeJNH7XBQvH/pJYi7MTfLstnEtuZrKAGIcpc2
         0ZdAIe6E2NKX4Bxvl3t+xYDJwmAkh7VCZXzSV+1QNiB9UcTY/E103Wgq5D7YdiouPAfv
         jw7SBVthRwRoPkqjeDJXapNDDUxL51QGLTt34xvyCQLbg11JARCRFx3XkJbSFPTXqk6S
         X44w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798703228; x=1799308028;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iU/jXJX7Szd2GhZmBy29uUdYyz8NluzLlmPT+jUHAi0=;
        b=BAvq50D8/ygv/fH76fgF/pRcPMtKGsd8MAzMjBgJQpTxsSZZS928iWIJrBbnXopu4U
         gvn9pn5Uv5xgagyZHaP3kvSa2RKWYYuKVTxXGPS68trxmuzUQFf08iDainak3FBJtOnQ
         XpEdQOewL+scBJwEIib5zkOtQjnxvIRe2x5Z8TcOHsm3HI1rF6b2MGGIjsexYtlZyvPX
         oX3g/oV5lsVWIYQrYJa9NwK0YqD67K66q0U9wiDVSTUyz5naXQ5zJZa4YSwV9W8hrPKg
         9FwFwr7aCSzWqasP7xH3C29Jv8pUqq1z4An41NeIh+jOMM7AvQAgHJwWclLJxSfPLDft
         1YRA==
X-Forwarded-Encrypted: i=1; AL+hErHKTCBJ9m/F8rHcxYsJgkk2bWPeHVEi8o0fCezfVhO1JWt9bN0eyCzUAz8kInGB8Is4epCqu/gsm7wsRHCv@vger.kernel.org
X-Gm-Message-State: AB4q+uHp2LoVUA6ORMOR4VgAueH2eWTuvz2cmCFaYxkBalguY921TURz
	jIyMUYRQPnttXLnjjF1d8qp9AOeOs7HTyRmt80WovZj5zts1Z+iIM/wnykQNicofpjfvxmGyPVO
	+wQO2ACfqJgIOVea+6G2jnF1TaSNYVKrVgPHlgfOkpwzfVF61xXHk7Tw+1Ifo6p5LugHF
X-Gm-Gg: AZFdTZd9+oUO4TOQd13QTSEVadm5QKDnmw6/iTAvSiOszNhHAkCWwsMbwDZNatsnzs0
	LV8xLoj06z96k1RK+p8WmzjLF2eZ2RinWj8wZZBJ9bE4o79YMx8RCZw1xpFYCnUc1mgnEfSVctN
	ago/Q1CrdAdtF6x4BtfZ9HpJsx9w6g7V7aTHNB1ytYDVtvyTmiPFV7Kp3F1ETsvWukhLoIc7rQm
	m7PviQYMIdm327ug1klEdb73Og7B8XsjI8f2ZA5uA3QQAOqDMOREQpRZ9o0wi0ZDoLQMvqhAQ1t
	UyLyazVu7uY4uwD80dmD16HiNaW0YO1jR5ABT+hulruRow8ZebCc7SnF2Ki5WbcihMmo7gEVbDO
	e/9GvfszmKm3P/Rw6CySOoZlRmGkrcxGLf0ZrCbhv7b7fHZWyO2JgZul2JOn4AzSUqxM6l4KR7O
	BPkkcdnWVYLTaC6xLFg2NU5oA=
X-Received: by 2002:a17:902:e804:b0:2f5:2d2f:dc06 with SMTP id d9443c01a7336-2f772334c35mr238838615ad.42.1798703228061;
        Wed, 30 Dec 2026 23:47:08 -0800 (PST)
X-Received: by 2002:a17:902:e804:b0:2f5:2d2f:dc06 with SMTP id d9443c01a7336-2f772334c35mr238838445ad.42.1798703227554;
        Wed, 30 Dec 2026 23:47:07 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.na.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f79964a40dsm166117335ad.47.2026.12.30.23.47.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 23:47:07 -0800 (PST)
Date: Thu, 31 Dec 2026 15:47:01 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Bartosz Golaszewski <brgl@kernel.org>,
        Srinivas Kandagatla <srini@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Linus Walleij <linusw@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] pinctrl: qcom: lpass-lpi: Restore pin configuration
 after LPASS power collapse
Message-ID: <azYIdWo-l4U7beu-@QCOM-aGQu4IUr3Y.na.qualcomm.com>
References: <20261216131607.242430-1-shengchao.guo@oss.qualcomm.com>
 <b8f28524-c1aa-4de9-8c58-0b25d416409d@oss.qualcomm.com>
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
In-Reply-To: <b8f28524-c1aa-4de9-8c58-0b25d416409d@oss.qualcomm.com>
X-Proofpoint-GUID: 097m9MkUi2k43mOwgBvAHlEs8UQtyAgc
X-Authority-Analysis: v=2.4 cv=RrRQvymK c=1 sm=1 tr=0 ts=6b36087c cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=OwtPhaJV3-HZa36DDScA:9 a=CjuIK1q_8ugA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAzMCBTYWx0ZWRfX6srnKKidzffk
 tGpsmYTY7fcYotQ58r966moqdTMLjedrbIqmRAnYTiNesHdl7bqtlZi6U5kFK8hHjWHq/6kcT56
 RbeJVm6QG+ZrYrh36NVlOV+LAfG1sWU=
X-Proofpoint-ORIG-GUID: 097m9MkUi2k43mOwgBvAHlEs8UQtyAgc
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAzMCBTYWx0ZWRfX/fyJQmQwMTqX
 z4mifl5j2KNnnL0BFJhFG2AQLPhIRbljmgBg+jIg0aiklT8K38rAcoDj31VJosH0rMgd99fz3q4
 ZWp8EagS+a1X8YdnCZFKt93pXQR9MCrusESzMDnDVcqeQqlv7AshTxdaB2Uvp8XNWzqIsQtfPYZ
 RTaY8GzFeKbbVdCGmj+gZdIU8bKx5l8rVczkgQwG0d0tDEixSJNwjD0RHN6BTgkci2rv0PEotSE
 mxex3nl8ajhR0IXcNV5XhN4nUOGgU9andc5PH7VBMIth3bVtGhR7+M/+AHQnShxlgbUb3WmhgW8
 N11/QzHNcuuMNuX4gMDjSHi3mezjQiPQevuWe16puHmDuYohI1pLK4H74ymmW8cRzkr9aYgHS+p
 eoRFLwh//PYUftn6+ddoWuV4SJRD2KCX1m+4dkAz5YHiuALicHUGDi+QFlzqiOUS/WqeQ/w2qdE
 Yv+laj1bJj8embTqVNg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_02,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 bulkscore=0 impostorscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 phishscore=0 malwarescore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612310030

On Mon, Dec 21, 2026 at 02:18:09PM +0100, Konrad Dybcio wrote:
> On 12/16/26 2:16 PM, Shawn Guo wrote:
> > The LPASS LPI pin controller loses its register contents when the LPASS
> > is power collapsed, which happens whenever the audio DSP is stopped or
> > restarted, whether audio is playing or not. The driver never programs
> > the pins again, so after an ADSP restart every pin is left in its reset
> > state: an input with a pull down, muxed to function 0. On the Lenovo
> > Yoga Slim 7x, this disconnects the clock and data pins of both speaker
> > SoundWire buses and drives the SD_N lines of the four WSA884x amplifiers
> > low. The amplifiers never attach again and playback stays silent.
> > 
> > Keep a copy of the values written to the pin configuration, pin value
> > and slew rate registers, and write them back when the registers no
> > longer match the copy. Write the value registers before the
> > configuration registers, as lpi_config_set() does, so that outputs
> > don't glitch. Also keep the value of a pin that lpi_gpio_set_mux()
> > leaves driving as it was without writing it. The separate slew rate
> > registers are shared between pins, so only compare and restore the
> > fields set through this driver.
> > 
> > Check this on runtime resume. The consumers of the pin controller resume
> > it through their device links before they resume themselves, so the
> > pins are restored before the SoundWire controllers restart their links.
> > A pin controller that stays runtime active across an ADSP restart, as
> > during playback, isn't resumed, so also register for the LPASS SSR
> > notifications and check an active pin controller once the DSP is back.
> > The pin registers stay accessible while the DSP is down, they only lose
> > their contents.
> > 
> > Since the runtime resume callback now takes the lock, initialize it
> > with devm_mutex_init() before enabling runtime PM, so that it stays
> > valid until devres has disabled runtime PM.
> > 
> > Tested on the Lenovo Yoga Slim 7x by stopping and starting the ADSP
> > through the remoteproc sysfs interface during playback and while audio
> > was idle.
> > 
> > Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> > ---
> > Changes in v2:
> 
> Sashiko still has a couple of grumpy points

Indeed! I will address with v3.

Shawn
