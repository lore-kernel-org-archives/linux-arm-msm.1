Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798081611;
	b=BgTWykKEpJt4qYcWguNA+wqDKckJK2DhlanKy8HSokBMxuHTLJPnuCyNL9lfD/7zDimR
	 0Y2iDByRB+fvq9zi3ncItKcCnrKnuMDLv+EMUtdo4PlPFty0gXjZMDbrmK6ZfudZvfGwx
	 mht8YqeabIqAvLOBP/hY4sZklxS3WNdT8p6tFKICz9oL1pa99PWCWIAL007f+t9PuTEeQ
	 avM1nALRGFnEkX7lp++sh3ysg1jD7cCzkFbTtMEbLVhHH6jy3c23n0XKA1Z19b2Ae6+Rg
	 l2oQltwTWgnyy5X9ZffQwNiBHm+VsauIuEG5HzLLTIEO0gMiP9yHCRbzMYGAoXnJKMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798081611;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 Date:Message-ID:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=rD2obwAKBG3qg+Dk4ZLfNQF0IlpvG6t5Rwfr5V4A4gI=;
	b=yNNzLxGhpM4jywBqH1EDFq3+gbv8rSXrm6aHC4gMxDZw9DMoA5JAjfEu9r04UKfIGY7A
	 Unko4b7xgiDFosOHRWsJUmLi5Zripwebah0At9N3gWzqs083Ohj5ctufRaGZG2yoZ4bmf
	 dRF/wozcegmjnxi0bgFaWXjk4Umktz/o/yqNLlHdV1rUnPvr1BWUWPzklWDNDGi0xd4xs
	 0vqqDKq3fIfY+S3X7cjEmNKFkaZAV6NG/U6bQ1ARvGWpYZpbOgF6x1KJ9DO3IYXSVxw26
	 C7VTGVWrKqIlZzc0jNXbVGb0OH3en2uDvbd7/DanyxEjtKeFeJWv/VtFR+hP8sPL9Sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="mK/Y+5IH";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gSDixX8T;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 060DC606A31A
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 03:06:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 060DC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mK/Y+5IH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gSDixX8T
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO1aBTa3349127
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 03:06:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:references:subject:to; s=qcppdkim1; bh=rD2obwAKBG3qg
	+Dk4ZLfNQF0IlpvG6t5Rwfr5V4A4gI=; b=mK/Y+5IHy6DpVcgqQP2v0XH/1HzGJ
	gT/Vnlgd0NYdYm+7xBeQ4YCSso87YUXei0T4OygcLqhjfzbHDsiyM3l6uUH/dXUc
	1KunE8Qy9bUEcs2YriQwQq0K00DNLaey42FRWtljkQmGipHE8fzp+842SLLRVk/A
	fHWsWniki4RWeBA1XXqZYt0R+oOfxPb7m/i7znEmaYp2uFAjDkcopA5gWCSD4g8v
	3bw7mo0S6BWXqJvC7RCF/EWnGkvjTGG6cEDa992jNzmGNfGAaG1v/Luf10M16HoH
	EaMXY2uJHCVBdCdSh12oqhMcmOJ5rjPEbdbI50OEMuaWBX3+1OJIkN9uA==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com [209.85.128.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrmb2h132-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 24 Dec 2026 03:06:43 +0000 (GMT)
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-8b74d3a1521so38238857b3.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 23 Dec 2026 19:06:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798081602; x=1798686402; darn=vger.kernel.org;
        h=message-id:date:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rD2obwAKBG3qg+Dk4ZLfNQF0IlpvG6t5Rwfr5V4A4gI=;
        b=gSDixX8TV/f8pVeD4TaLPxrcfzzFaqO72xXm8J4yOEgRjY50xQVaRpCSNHHmYwB/3e
         9glRKCEZeRB/GpO+Yav82xKoQoNYKQ5rHj7dswYSPnR6HjYldhKFC4t+JdyZhnLLL/8+
         BPOMwppi8TG8AGhmluv5et+FBrZACggYjK904V0qapU6sY1BjCxFOQpg9IQ58bCrVjSJ
         CL/A29Agiu52SFC4jZHa/FpR2pHuI+3eake8bct50kyVGWQJfGv3psyx/ZGJpT/wikTF
         vV6A6KKsEACDbGIVsvw4E6QKC2JWIbZeri8ZtUqfD8FVMEYybuS6IyfOPwBb3rDofA+E
         UeeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798081602; x=1798686402;
        h=message-id:date:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=rD2obwAKBG3qg+Dk4ZLfNQF0IlpvG6t5Rwfr5V4A4gI=;
        b=bhdxk57EkCHysn2nnb9aFAH+/Uio/TKBYuOEBD3wxSvjdycHGobEcdGh9nJL29VwD8
         iNvokxNGqh3BiupzYhm3GhWbXEtdn7emzwFAHI8Nz7TYyaYAsjxGlW80RKjT2MsrxMEo
         eIeTB1eNztZFvMpjpnUYGF/1n00qP/A4LrfTXExFmDIXzUXX2HrXejbjKdQaqqCduZVn
         qPJtHUb9P8viPDPDULOzV83fuoMg7briuC4MbieE3gQbI5cup+GdQ2S0rmpyeWIg8k0H
         e2uDpChs9Bbn22zLpfbRtVoYCxMp+v7G/1Y2sIjKeaLunTQdcVjdYtwaDx2RZ1MzWGco
         cCvA==
X-Forwarded-Encrypted: i=1; AL+hErEg1kB8LXW4EJ7hrQpXU0xWyzjb63kw8Jpbu2QkvXCrUipPmagJXZtcNHyEJYNp5ypiIvZOKa603kqU8U+x@vger.kernel.org
X-Gm-Message-State: AB4q+uGv4h9PheNXCfKClYH9xhS4y7MVa5fkkMS62XsnnE/mIkeiQqbS
	dv4VFWXmBBr7HTPqdkbfQ0UZdQzZnBrfLEW09TjCiKqyXjYNJpIdCyfeUkEx7mEz1y/jFpSXZBm
	Qp9yjZmFwaZtiJjW+2FOSd9X4pEEwpqAq7ptuwrpu9exUyBjlsNd7bI2vyWQNvW3R5lEU
X-Gm-Gg: AZFdTZejX30ZCXmY2A/A2r4kA9r4pCy94oJJCN6B4e4t4yEn4lfDEGxU+p9Z5lPpFFm
	HWIcq3d1Q5C47OoSNX2KI702nnEtreMI71Y93n/EbvYIcjYEkgeVzxCvk1GAVR+g4tMixchDdXw
	WHa7K7FoFDZSsY2l+/eqzSjB91bFX67kqN8gfJLWyQMYD/bP/SKzCnlG4/BdQ0Yb4KV0gzr9lsM
	P0AZ3xeWylIPzC4n6wG3PbrBVmcIW7707OVkwq7/FGGPvGY/WIKH/L/J2CT4RctISOFRjYLHSVh
	h2VZ9rWLhOAxzzsiSM9DdQ259HYF3LG0qv70SpqrejFO5HY0eq9iPW+C5xyHy9WDiEfRIq2oG09
	OUW5gmTa3hBHOm8eI7UARHTQN5wnwQ3kP9/JZ93qtWRa9RMvDti0nWD3Q4QZe5iPEFOJPgpcaob
	+1VFW2j92uMR4vltjR35FSdYdi3plD4c6MCaMCeWXouREbWsVKXW0HivQ=
X-Received: by 2002:a05:690c:312:b0:8b9:267:bf65 with SMTP id 00721157ae682-8b91934f6c4mr28534457b3.41.1798081602158;
        Wed, 23 Dec 2026 19:06:42 -0800 (PST)
X-Received: by 2002:a05:690c:312:b0:8b9:267:bf65 with SMTP id 00721157ae682-8b91934f6c4mr28534107b3.41.1798081601421;
        Wed, 23 Dec 2026 19:06:41 -0800 (PST)
Received: from x2e.localdomain (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b91da9b7b6sm28215897b3.21.2026.12.23.19.06.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 19:06:40 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
To: Marek Szyprowski <m.szyprowski@samsung.com>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org
Cc: Vladyslav Tymoshchuk <tvlad744@gmail.com>,
        Srinivas Kandagatla <srini@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Jaroslav Kysela <perex@perex.cz>, Takashi Iwai <tiwai@suse.com>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>
Subject: Re: [PATCH v1 1/4] soundwire: qcom: Honour the irq trigger type from DT
In-Reply-To: <e3b383f2364363a710ef5e971f3749c4e4f14c05.1797612032.git.m.szyprowski@samsung.com>
References: <cover.1797612032.git.m.szyprowski@samsung.com> <e3b383f2364363a710ef5e971f3749c4e4f14c05.1797612032.git.m.szyprowski@samsung.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit
Date: Wed, 23 Dec 2026 22:06:39 -0500
Message-ID: <179808159917.553390.11922393941508368547@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAxMSBTYWx0ZWRfX38V3L+dfiHWR
 oKY+jqqn47WIT2xInFkywMFJ24UzGHkGZ/fQ2pvA3QebQX9FqzOXaBDc/eGvuAcWaBe+YuEQczk
 bdnheX//FOaatfhxUX7/mwISP3/vOUfY/tK3iRVHkYhmlKrKrFvxizR9BiCDb1yATO/yEwe8Gl9
 7LTpHvGw/SDDLu6tHgooicaXl6fzZf7HV1ET6fr+2HrvH6tZTaYvIjznEUgF0Iv95Gsi4g5h3Ff
 04DiYpXLlYYti/Y0EbEu1c9amXBtfe5x04Nozh+jZaQ2AUPOrc/tHwMJkqwSDFO6yberQuYDoh+
 owyezj2NBRm/YazYBCCgFb+XJaICKRVaVAwUa6FSu0DjJ+cUuiaywR+yIgxe5lfocqiOfQ7d99f
 CYsh/OJF3LRqqjskZ+pNSz1WWy7upnkcyvQ2qIBhMyLPY6l+Rd6nSRK+S/Gy0Vnx3HXmH7w4f9i
 TIuhEGkoXLDEfflSRww==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAxMSBTYWx0ZWRfX6PM/c9+61+pR
 JaxLSNeujJdseN03Nt9w5jTsanN4mWpjqaGyh9SFs+SO5i/U2+yDcZP0y8STodjj9ouRF8zytwc
 4Ai79UNV/c9cpi1CdSzl+gs72Q8bYzU=
X-Proofpoint-GUID: hsIcrj0xY0vs5eqiJb_cNoyxBgBg6rT4
X-Authority-Analysis: v=2.4 cv=P5ivFSAu c=1 sm=1 tr=0 ts=6b2c8c43 cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=6jbKIeu7AAAA:8 a=akPGWcyDQ8dKvUNR93kA:9
 a=QEXdDO2ut3YA:10 a=kLokIza1BN8a-hAJ3hfR:22 a=-0VUF4iAjVmhXKmeMUOz:22
X-Proofpoint-ORIG-GUID: hsIcrj0xY0vs5eqiJb_cNoyxBgBg6rT4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_01,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 impostorscore=0 spamscore=0 priorityscore=1501
 clxscore=1015 malwarescore=0 lowpriorityscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240011
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list

On Tue, Dec 22, 2026 at 06:07:07PM +0100, Marek Szyprowski wrote:

[...]

> Do not force a trigger type, so the one from DT is used.

Vladyslav sent a fix for the same problem last month and Srini has
reviewed it:
https://lore.kernel.org/r/20261129151323.1879-1-tvlad744@gmail.com

It keeps the rising edge when DT does not give a type, as in
sdm845-wcd9340.dtsi, so I would go with that one. Your patch fixes the
rebind on the UNO Q as well:
https://lava.infra.foundries.io/scheduler/job/744328#L5333
