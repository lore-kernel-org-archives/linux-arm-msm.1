Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796988114;
	b=b1wnvcK6gCk1Gt2b2X2+xOELkSWT8Kq+AyD+/7X97GmK5eN8e8qYTNCI3rTzUdlcKquw
	 p0P15w8QNBWM6lM3ObeLrC6o9r4M3aENTMYu6WRm1g65NefpOtnJRcSwi2XRmzrmB/yHt
	 7+uQ7KBELr04RoOtCdq7M8vpBate9zbJkkeYxmnrBjvBvNmpm1pTorV3LTBqKud92J29S
	 7mlvjzugXLCAxajioeRJZ4shCDh++pOeKkXjOULIZUIG1bPdnrUv/qVdCspfPydPhr3QB
	 HmtmFcZAYVYy79foUdnUIxX9nVv71r4wPqTcnCWLgw3xPRZklHOqKt7rijS9t5Yr/dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796988114;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=80kAeY+KCuNDfbnfBdLJOkjb3i9lImvkdOtJBXUPpMc=;
	b=VvAlOYiiA1fPnK0SykerPrUWcI5C9d7ykbifz26MPVNCnAEd2HtHm2f7xeWYAX0YWCig
	 OL24S+npz8fT5rJW43ZD4vzSyz1Xj44X1oMlkKKktxUPqidVBfjIbynw9pF4CDspLXv9r
	 NPitWUg2MTT7hwWNdorXtFwlVxDZl1GmGBF4BH1yheXNC3Qxdkye9j2bkbvI0HjsWn81p
	 EPfNZXscW2BLxiwUjjVt+hU0fBkqg9jQ2mMHUZhbu0Dt2LhnYa17st5+E8bNNeOVKsVTX
	 L7lqs7+yacAB02xcRQx3HLm1LFQ6WgIm8LYIG152OGJnscXQjFxe1uc8RaTjUYzpi/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ecLCgC7c;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ouwchxum;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40ED4606A325
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 11:21:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40ED4606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ecLCgC7c;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ouwchxum
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p5jR1483842
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 11:21:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	80kAeY+KCuNDfbnfBdLJOkjb3i9lImvkdOtJBXUPpMc=; b=ecLCgC7cF58s2qCq
	s1NfWDb2AF2VHa5p63iBX8NWEamSKlGG33MYEupnqNLv736LzUjEDhaag0e3u8nA
	uYqLeCjrOAaohY2lQdjuRFfYp5yykmwZWtbaPKaGhtakk0FrkOWulJBNI5T/PYuj
	1E1sR7fXWmxR6AtjGsMRxXkM7RR/SF+bWIqlGapawDKoDzX4lM34vVjJqkn0bEww
	0bwf0+7UNSV6iif83lEmKRvzHlfSzEwdBKfX8VUB940RmeNhsVonN4iI9X4LyJNt
	IGJ/R6vPp9fAUH39ZQ61sDlN8J0BLKIrjyhnSJyDm/3wHKzbUe76qmx3VH6HX4hF
	+Uklyg==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbukh29k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 11:21:52 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55d53d0bd3dso8709671cf.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 03:21:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796988112; x=1797592912; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=80kAeY+KCuNDfbnfBdLJOkjb3i9lImvkdOtJBXUPpMc=;
        b=Ouwchxum3GQHcxN1UC6NH1d8IKY521B7yygUgwUONskQp/AhGnKopRCFWiiw5VrnlQ
         sIz1KMbCaxGGA+qwdjGIBCyO0iNu6++DrGCYg0nqSWu2fy2tEiARTvvEoLHiaPmCdgBW
         bJm2UpCeVfXY5q/j/5v2jVvhcALuGf2lVyqJc0ioxeVOTh0u9OIGvJMT4zsqC/w8k2Nq
         AezGfBb7WXtdG8Wuh4pTu+ncAKqnCYvdbFxfvYe3R3P58JNa9EdWxOcvI+2J1avy2G8w
         FdVEBGecq76X0eNP6fCX1CsJnTfwqBCdb9olZaWnuNUHfTysn48aQV1dGmVzUpVNU+g0
         Ucvg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796988112; x=1797592912;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :from:references:cc:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=80kAeY+KCuNDfbnfBdLJOkjb3i9lImvkdOtJBXUPpMc=;
        b=b6M+cX+EQ6O5g6bEh6Q5spp/4LCiaN7TGhEj16MgfIVNq7c269Yg/030vbtD0bM4y/
         b3uPiEZYOx83TcOWHpTW00i7w7FQJ3okseHEFlEgYfakPhw8caAsww/4h244XD60PYDP
         b84mV4E/D2jnTXid6h6YYi4ptJIkb/KDdZeQxSByqfHHrNAaV40yFR1DYflZYSLV2Tei
         wnKl/JeB18xj4EjK+fkdsWhZO0QiyMSMszPxPdTT5HcxNxFZPcgDHgBw66/pAlyZKvsK
         NkyUecxjHjlae9Bs8+EHv8FGjm2W8n0PjNdTzcnVwZkxa/pE2jjPk26tQlbMfy9bTaVX
         Z2Tg==
X-Forwarded-Encrypted: i=1; AL+hErHx9R8Jdsfdf+9u5ePC/7Zi7lwangscaQvUpHovc74lsaI8eK0/5NbPPBIJfjongxLGI5Sxs0+3d0Nyw7B2@vger.kernel.org
X-Gm-Message-State: APuU4Z9MafgEernb6+LywnKR+iiY65UtMnho+IqY8rqRhCLouE6njbu5
	AAydU+loTJ4HG9z4J4fblwjKiB6GydmzpN6yQ0SjZBPjQmemvc386nA2D36u0AkaeQ5XjkENFjh
	uqati5thHhZIVS3yfhAz8bveCf/xFvF9pFKKWBYBit5y9jrx90LCRQQutmJqgWJ3/OZu6
X-Gm-Gg: AZFdTZeyCi8TFcG3JAV/d8E7rRRiGUC0YkZRn6DPVkQ207OLuXVD8a5wA+2H294IpPF
	CC4kb4iSgnZK8+C0CtuJHr2s6tOkYcrgBtdp1A70D2vxnFKO5ZWyeEeAoVKx9zq7wb1qC3MEi49
	FTJeIiYGve7Og6QqPeMK5iGUpR1db5pc6zJOqz7KGNDMRYMKssZ1nORZzMKiuiJ/PJPJ5AWJL9T
	cUOU7NHzK9LP85CdsMusaOl0LNBiAKT020nWkI8OPUt+XcsNAvSxABIrCNw/TkkEvL641QzRE23
	O/Tl9oLOcT5MBR8YgRmKTWe/2ZZ/QFNEWoOv3GejGkdKzcNNFVvRNULGGj5S1lYPNqD8Hmsfi+5
	7WiJC929XGFkTrxKPfjG0zqflDoGuXmeYokI3qT0wiSaxZU/HhvmEr3s61tVFASn2TPWhdl9NKQ
	Ze+A==
X-Received: by 2002:a05:622a:1389:b0:55e:8625:4870 with SMTP id d75a77b69052e-55e9d4f3132mr16511641cf.5.1796988112228;
        Fri, 11 Dec 2026 03:21:52 -0800 (PST)
X-Received: by 2002:a05:622a:1389:b0:55e:8625:4870 with SMTP id d75a77b69052e-55e9d4f3132mr16511251cf.5.1796988111781;
        Fri, 11 Dec 2026 03:21:51 -0800 (PST)
Received: from [192.168.68.120] ([5.133.47.210])
        by smtp.googlemail.com with ESMTPSA id ffacd0b85a97d-4e3430b8aa4sm5292129f8f.55.2026.12.11.03.21.50
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 03:21:51 -0800 (PST)
Message-ID: <cf80422e-d6cd-41ba-b97e-aadb99accfcb@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 11:21:50 +0000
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
Subject: Re: [PATCH v5 00/24] ASoC: qcom: AudioReach Active speaker protection
 for WSA88xx
To: William Mantly <william@mantly.vip>
Cc: abelvesa@kernel.org, alsa-devel@alsa-project.org, andersson@kernel.org,
        broonie@kernel.org, conor+dt@kernel.org, corbet@lwn.net,
        devicetree@vger.kernel.org, konradybcio@kernel.org, krzk+dt@kernel.org,
        kuninori.morimoto.gx@renesas.com, lgirdwood@gmail.com,
        linux-arm-msm@vger.kernel.org, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-sound@vger.kernel.org,
        perex@perex.cz, pierre-louis.bossart@linux.dev, rdunlap@infradead.org,
        robh@kernel.org, skhan@linuxfoundation.org, tiwai@suse.com
References: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com>
 <20261210181618.29458-1-william@mantly.vip>
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261210181618.29458-1-william@mantly.vip>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: OkFRqzRfVekkRGnpHRjIeX_k2hXozHq7
X-Proofpoint-ORIG-GUID: OkFRqzRfVekkRGnpHRjIeX_k2hXozHq7
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0NSBTYWx0ZWRfXzhdglta0U1Hj
 EBDNiojZ1Att7CWXVykYXNBTg35934tcSax1KwYZdWDGEqqoQE8EsMIj21QXgQ2slOrIygElkaP
 Z1e/Cff6nKsXg3Ob8GqkHXLu5Sivp32YxF0+XYxqOgvKowOACUjqbHnlv8KEUtB5KGcgSt6I3a7
 QeD9mlH2vitTDIxXIWt0EHZAfelNUFY+jBhdc/RqGOm1lujtjk+qyBs2zbfUNprRbrsyIzO9m+T
 Kp/KdZVWX5dslcXZK8nRx7adJwkBS9KHmMEjhzumqJ9z+dmqXvQVZB37InEcDWW9xvM2lxiLE/9
 4GYzGiAjdOSzibsMUGJnUgHyOCoqLlrodalJ9KkO0FS6CkTI0EY26Ni0hNNrtY8ImL0YbUbhGJe
 qJqXN8dXCkmPkmPYetb0TC44CW6veVukDxhYxlz241MF/m4yfdQ9B4mlLflmAsaopwijvGwWczJ
 uaCm0+HNVrKF/M7ssSA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0NSBTYWx0ZWRfXwAxPtHP6mLVl
 9aPX+8YoePX/qBEoGPK0189ERuAclevLnULW+b/60pM3THVg5SvZg3YNHqY0W6EQPaiGxrjuk5s
 Tz71+hK5vbin7Ya9nMNKBFrkFSj/8/Y=
X-Authority-Analysis: v=2.4 cv=BNgmP1QG c=1 sm=1 tr=0 ts=6b1bdcd0 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=NEAV23lmAAAA:8 a=hoNXsKQCc_rKPoSDKJIA:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 adultscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110045

On 12/10/26 6:16 PM, William Mantly wrote:
> Hi Srinivas,
> 
Thanks William for reaching out.
> A data point from a retail Glymur machine: ASUS Zenbook A16 (UX3607OA),
> 4x WSA8845 (woofer + tweeter per side), x1e80100 machine driver.
> 
> Without SP, the speaker digital volume limit of 81 (-3 dB) in the machine
> driver is the loudness ceiling. Even with a host-side port of the Windows
> Dolby tuning, the output stays well short of Windows. Raising
> platform_max to 87 gets roughly to Windows level, but needs a software
> bass limiter to avoid low-frequency over-excursion. That's exactly what
> SP should handle properly.
> 
Exactly, I will be spinning a new v6 series hopefully today or early
next week I can test full end-to-end on A16 including the full tplg
changes and share it the details.

--srini
> I'm happy to test the series on this machine, including calibration. Is
> the glymur branch of your linux / audioreach-topology / alsa-ucm-conf
> trees the right base, and does a 4-speaker Glymur retail board need
> anything beyond the CRD DT changes?
> 
> Notes and configs: https://github.com/wmantly/asus-zenbook-a16
> 
> Thanks,
> William

