Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797859096;
	b=Q71OMF0j7J+JEqyW+9b0Jwt+sItmLxO3Yn1aw/lUntpGt3wvUqcYh+CgnYpBYWBY0I+C
	 6qToomm66MVAcZ+jm7/rUGPCbTOcv3eyRo3gsGDTHDuV9RhCNM45ngAx1sSNH1QX4I2az
	 dYWYt56WXvOdR68g2Eh3Hai4suGEjcJ8CBD4gy7aZs3b8EkxnsfvGYpxaJl6hkbJjIKs6
	 QMh29YqUwTMUme44jTNOOz0WI0X1y4zSMxH4bx0yXCHuQJH7rBHNF6Cq80l81MckcXiV8
	 JPrZqYgJqgZY+T4bKkX+cTdbJeUlWQB2LFY/hZmBAGyXRdX2bF8MuzqrHr4lNFSDQdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797859096;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=PwZP8p2rnhnb02NMHbX5AsPD7025l1j1nghskCQBZGA=;
	b=Nu+B0GxMCS/XawMLjGJ3frwLRWI6y/YPL/EvQq+E+8aZuP8zbN4O6vwPj/+B5bDAYkYw
	 qMCTgRjoPriViEs8rloxSSz1f8in1TqlLO3gX4MV1v7u53CKhDQwBaRxhecFziwqmrS0K
	 yw5pN+KOF2yWCTlHtaW+pORQNCVbIedzk4IcoWhioNgj7f8rQBFlAPG5tba+UifIg15KD
	 GdYIa1Re19DqUItnf72bAPkg0wFVHXcrM4hAX3mH6aJyhxxb8CCf1Yjj151pBAa+cIljF
	 2x9ACF06+Q+Ycsg60ceg602V7lIgycEaiTxGIuCvaxM4r3tnnfmWNQbIxzm5aU7j60A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gvqNxPF4;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gnUB0nM7;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17E34606A336
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 13:18:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17E34606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gvqNxPF4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gnUB0nM7
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBVAE01036799
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 13:18:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PwZP8p2rnhnb02NMHbX5AsPD7025l1j1nghskCQBZGA=; b=gvqNxPF4kBdxlkWm
	ueujidJbITLhH5QgfvkKlM9C56OU+AiTLy61nnoJmLBnDSBp03CRW0sugiMW/5DZ
	pPiRlXg3rV2uvPC2Ql+xV7w6h+cyFa7R+PYYxIg/E20W1q7RuLl5G7FiRupKqp8l
	QfzChHc/NHM3OsE+zjGcHgmTGT9Qd29e+o+D/eCBPmfCpu3lIxiQpiFO1PagBpFD
	glhaWu4ndNin+FuaqL6huNK/w8MJlC71BT9x8weUaZaOiWPiEpJ1CwFiaxprZoJQ
	wmIo7tVkbCsQp9zUKzLMetE30W+Xp5TePhOi1CrW710grCkyMsgTxffTiglYX9w4
	CmavzA==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3rha02-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 13:18:15 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5f1210f6638so220808e0c.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 05:18:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797859094; x=1798463894; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PwZP8p2rnhnb02NMHbX5AsPD7025l1j1nghskCQBZGA=;
        b=gnUB0nM7ZXtq1Is7NA90QxPlbQuwZKLlNIVHy/f/kcwD9WP8aGPVC8hzhlYfLe67NF
         H8cYPt/x4QunxELiA7aiAFfxDocfUxigZrDzA249ikjS0/N0kK7eGsQ/BYrisL0R+oCr
         yEcguuqF2UkLd86z3wXzpAEf4iSwGVgQVWRf+Dn6E0MtZWGsW/DRV+g9EQevuV7J8Q4D
         bDjNBhb9ZyNGTsnbf8jvF2q552KbThtaSEH3R7E0O/7WD+G4nZBPI+aK9X5Oq5oy1jZl
         /M9Zh3BfAaK5Nv/r4xVFUhHJKOJtK2Oer9cZvdComSflUaLIHM7sYxuJFUDG6EOhF63w
         E2mQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797859094; x=1798463894;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PwZP8p2rnhnb02NMHbX5AsPD7025l1j1nghskCQBZGA=;
        b=2niBy5/qU4EU98gj8Pp01MpE0iKkt69wICEK/ph00Qi1Pp3OrqORdnJF2uMqi2TMSd
         gSEiYAOuOo7Anoksn4IFP1gQegoiNRBzvsSm8mJZjEGRQyL3kaFgXPXzXz17ikXvAg+o
         5/LpeHIQL/QVEUNlgwzgnSfg2Xc6ryu5V+bGHdpqecfeTYLRz05rvvduymKmXJZqxH4m
         TM3wgwXVFSlIsSbETGU8ozUdDZ5T6o7gvAPtNnba2xuEawO12iJGW2xaIN2qN/17r5/f
         JiYiccUHCsTGndSRY+0sdceOi1uWk1NQ7MIETMt6UNh5TI6qZRmmRCZNUht/F7FNbdOb
         V1ZA==
X-Forwarded-Encrypted: i=1; AL+hErEt0R/mQrNMp1fZUWEDxP+bTuzIYjc9TN3PCUNKJc6innGzU08MkMqfpgL0/V/RF1V7I0kf0sf6tjrE581Q@vger.kernel.org
X-Gm-Message-State: AB4q+uGVK/dAdAP9DLoVffgoga2MyYBy+PH4SVZzV/sIxBvMwQ+G72xu
	ApxgNO9VYXfo+87QcqTXujk9TGIJWyb1r+qtKI/6TnUIdIq1EtKYMPhZVxZTeelKX5uqH/co14J
	7R3+r7WhKOr0KPblPPR8XH7N26fvjqDsG5A+diLTTnSmoj5t4SHg6YfXecJd/lbnlnVKF
X-Gm-Gg: AZFdTZchzFw0OQ0jtHHASQqj1cunz1tM9344AIqEdTGm+Za5EgYWGrvZBYSBiYTJcsd
	5Gk8iMGyiuBQmjXIkKUb26W6S2Zk63nM/zqVllH0i6HRV66/81oBe9WxtHGuMrQDMmAQSA2EtwW
	2sm4yuxws7thVTGOEtKbjVoGfx2rGL91gqxLOk8yeEX6pH3sr18BxfFMmjp6reyKjCrOUCTCGDk
	39oRLxL/QZ2I4cH7+2hHrGMhUXz//ikOS5Tc4kXlvr8yGTZoP9DLHxP2WvHyVqFrZCmOLCX42Em
	nrCuwfc9in03CPMvo5ldRwlLtHiMuHcV+0enMCbYxmaCUHA5wi1UYz77HYy+YpL5cAxMntEEvNs
	gBxOi8o0UmTmzaxffIPdvk+VMI8+tjRzX2TWnYjTssKNtLrWIUuE1fHtRTZPbG6Png0Q6fHwEuf
	bZmUjfTA==
X-Received: by 2002:ac5:c5a9:0:b0:5f1:be08:f35c with SMTP id 71dfb90a1353d-5f1d886dc46mr1761362e0c.1.1797859094127;
        Mon, 21 Dec 2026 05:18:14 -0800 (PST)
X-Received: by 2002:ac5:c5a9:0:b0:5f1:be08:f35c with SMTP id 71dfb90a1353d-5f1d886dc46mr1761330e0c.1.1797859093602;
        Mon, 21 Dec 2026 05:18:13 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c59d2ab1ae7sm38806666b.56.2026.12.21.05.18.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 05:18:12 -0800 (PST)
Message-ID: <b8f28524-c1aa-4de9-8c58-0b25d416409d@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 14:18:09 +0100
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
Subject: Re: [PATCH v2] pinctrl: qcom: lpass-lpi: Restore pin configuration
 after LPASS power collapse
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Linus Walleij <linusw@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261216131607.242430-1-shengchao.guo@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261216131607.242430-1-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX1t+Y8qwX6cJv
 LImpHRp/gfKHOVum6UpLnJ/NRsh4srG+EaCzU6TBmNHahGji8lxhzShtd+srbndaZOF2kS6ya++
 v5z6iiYnqkVnTyNsjnFloSjXOXkhjnKW5O/ELxng3vmuqc6DiW8VRByyF6KSExyfmL5M/mHcNUc
 wlKXRo6kaa34xeLnbiyXavtmq5715FYJxh3qh6JLnWvAXh/Xvs/zyemzyMAGCzVPAzGXwwWnM16
 sTXMtu2JgOo5yQnMyK4Jm5DfcVF86KZhz3JnWQhtXfgzVaAPtUZYvenx7o7luPoSTGTQ5gt7Mwr
 I8WY3GsaGkCeakoSg9zmsa8D4uTS19H06PIRR/yYZQ3L9+iGZNeHxYYRvAmUTncMxJx/lIysU1X
 wThDnkxhonfIZ9Jk3/HaDbufZb7m2tMbjEvYiJyiZ+DI0qBJYAiJci+xn0Hc/64YGDlEJligeY3
 b3BYH2juejif8pK8ShQ==
X-Proofpoint-GUID: yWqEbKYchkXT4jABSptcpjnwruD6UeOi
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX5AKHVu/dSU+Y
 HyKNuZgt+47mid+RooMlApIgxU/eAzg4R5aY7oWuTx7fAQW752NXduEkF5R08RZXA1DfDNF3UdG
 eLYoKg8Pc+Z0tiUUDIpWeOKKXtbXWuU=
X-Authority-Analysis: v=2.4 cv=GYSCDgXL c=1 sm=1 tr=0 ts=6b292717 cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=4jDCy1W9mg1DQbjohmcA:9 a=QEXdDO2ut3YA:10
 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-ORIG-GUID: yWqEbKYchkXT4jABSptcpjnwruD6UeOi
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 spamscore=0 adultscore=0 suspectscore=0 phishscore=0
 malwarescore=0 impostorscore=0 priorityscore=1501 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210031

On 12/16/26 2:16 PM, Shawn Guo wrote:
> The LPASS LPI pin controller loses its register contents when the LPASS
> is power collapsed, which happens whenever the audio DSP is stopped or
> restarted, whether audio is playing or not. The driver never programs
> the pins again, so after an ADSP restart every pin is left in its reset
> state: an input with a pull down, muxed to function 0. On the Lenovo
> Yoga Slim 7x, this disconnects the clock and data pins of both speaker
> SoundWire buses and drives the SD_N lines of the four WSA884x amplifiers
> low. The amplifiers never attach again and playback stays silent.
> 
> Keep a copy of the values written to the pin configuration, pin value
> and slew rate registers, and write them back when the registers no
> longer match the copy. Write the value registers before the
> configuration registers, as lpi_config_set() does, so that outputs
> don't glitch. Also keep the value of a pin that lpi_gpio_set_mux()
> leaves driving as it was without writing it. The separate slew rate
> registers are shared between pins, so only compare and restore the
> fields set through this driver.
> 
> Check this on runtime resume. The consumers of the pin controller resume
> it through their device links before they resume themselves, so the
> pins are restored before the SoundWire controllers restart their links.
> A pin controller that stays runtime active across an ADSP restart, as
> during playback, isn't resumed, so also register for the LPASS SSR
> notifications and check an active pin controller once the DSP is back.
> The pin registers stay accessible while the DSP is down, they only lose
> their contents.
> 
> Since the runtime resume callback now takes the lock, initialize it
> with devm_mutex_init() before enabling runtime PM, so that it stays
> valid until devres has disabled runtime PM.
> 
> Tested on the Lenovo Yoga Slim 7x by stopping and starting the ADSP
> through the remoteproc sysfs interface during playback and while audio
> was idle.
> 
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> ---
> Changes in v2:

Sashiko still has a couple of grumpy points

Konrad
