Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796833248;
	b=cmoQZW1YCtWmeT3rR79HZfuDqh9XNTp0kqvw0tD1gMRYFHFSKtFx2+/C8qUrv/hwRmy2
	 Q6TS4DKlIhNt6FD4lHaDK9ep0uibzhJQnid7I5noRMbDp7pQGQqT7z+pOYcUa4XNlXoWj
	 V9+oaZub+m8oFfqT4F4CPFhTeErej3aw4LhVmXgxYFSMdzaE3W3B8tDj+8qM/sJ++rHbB
	 Z4kh5BArgQBH8Ecm0YIo0h0Rj3MINcC91QIjTOVuROvhG6vUVUkVdpjdDULDNT1Km7V0K
	 7qYpxZeJeQlBQnLp8w+DBWNU5TagqIGVYPnVa/tqxHAfR0J11zWdhYQPhXDv2Z11Xdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796833248;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=vyIShNP0e75BHsEAWDwncpjZXE5s3/Mdh1yv8/ENuQE=;
	b=zcB+nuUMXQVMxIop/TOAz6xNuiMtRU/yCO1glylSdCJghYD4qc+zZSYt8oi+MUwUxvR/
	 rOO8VSmjcG1QJEAL8Z7WZDIC7sssArALEfXqrR+/s8DunPN+/KMbrj6cfypQLQzmNMV0U
	 XKHVx6FYcwuh/vnu6ny6//CysmFKO8WVtPBu6POaLA/l331uGfPx15nPZWc7WlQW0L2YZ
	 gjkhJeESduHkT/EUamp98z2aHyh3vBnyRkaWHVV02GUmZR7L9Fp+hbXgj0c6oWeQ9DOmK
	 StMGGQ2rifjdBlRw1oUqjs3XNIENuMcOlgJdD7dLMb8Ai3Vol9G/dTEwQPjBHmehjYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="DY5/4+UI";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="g6rMW4G/";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCB5F606A31D
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 16:20:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BCB5F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DY5/4+UI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g6rMW4G/
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASBju2324233
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 16:20:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	vyIShNP0e75BHsEAWDwncpjZXE5s3/Mdh1yv8/ENuQE=; b=DY5/4+UIF55j/hK9
	aAA7eQ6Ma23NfLG/QpCXqgmPYDsYtf/a+QR+CKRMhmwSk3OYhj8YbiScn+vGRUyf
	BqK95ki6o6+NulcBAmWXxymVQ6XHiIytu0V4Ir8M4O4IaB0nmxqYSyeB5VnWaP80
	cBs9yNz839PlRxICbm0ZnBpZjE8d1HwJ1RIGYAYE5p31s9xA+7rvrqlELYyWt5qM
	TMAEd2oyiqE2xlCMcWAC7JxXk57QZJufivE8NJN/xUVzwt36zitiuMRYMTAsLJY/
	FAbFPpHzm22zjLc6ddBsNKMG4MNpBoFJnKnuZL0Qpa03xxkS9rHIdSat7CBRF81E
	/aR+fw==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf2amj88h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 16:20:47 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5f02539bed9so63464e0c.2
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 08:20:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796833246; x=1797438046; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vyIShNP0e75BHsEAWDwncpjZXE5s3/Mdh1yv8/ENuQE=;
        b=g6rMW4G/BYXeb+DPBa5DB6QSEfoInqD7KOKvgV6L4LPkCqaq9dS4S5Bg/tuvQLQS5H
         /BpWj5rfCss40o//3WvKs+EYAqapq3dcYQ/vHhNx8mHoFI+x+R3YxlQ0i5vzZ1b1osLk
         d1Z4d48rEbqorY2brAWrYRVgS0j/J77KR9KGgkuoSIvGUJf1TLrzqgtsGqID2fApaRw+
         NWnYiQSZsajXcBI9hmuZKi+14tmohHj7wWdCoz+qX/vJQmm5gzx9OndW5U2zYZ7pQRjC
         v2oGMZb4TiFsHZVlKNYqWivQkxi6e3y9ah0MHTn7doRnYbut7Uch0WzIzwy5NpgIelHA
         bTfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796833246; x=1797438046;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vyIShNP0e75BHsEAWDwncpjZXE5s3/Mdh1yv8/ENuQE=;
        b=qU3VTwY9myxpMPN9zf8FsiCCur2fpmrAFzK9RAozp99POo+pxCCwqZMwGLvpwHDjeM
         Tkzt5tS/wQ0/Ur+pj0AQPiTeCkIWwgnNUHAjwLrSqvWQnmdnTvXxes/OYESx41zuVgSh
         /jK4SscYUQB5c9bsYmc2B+Oqc0Ntgh1rzA9bEzY41CL7GAntJOVVNhFGAhsVbTHzgD+V
         IcvNSWiq4kQTGfZWAipOqprFsM5VMHPSt8KFe1sjJJzC3qA1dNc7S9vwB0fof6zXHNGP
         TKCxHX4j+u2jQroJ42/GunBFQZO9LBdgpsbc9uE8Y5t8L74NeeziWaAIhSD8QCbS934L
         EPmw==
X-Gm-Message-State: AB4q+uGmMmu7tF9P+zZFH8uYh/CeLLqN2u7UB8XFUA66JPX4RKdIJcXq
	d1qcmCgvKyrAVnr+9SAWqcghHv3xKTOvSiIay9I/j1pWWVGffvl8DzZxePls9xD3XkPJvakYF1m
	6lZ2AB+wjxFpJ64/U31zGIT+o8/Udj07ee8pPmN4CizQr8pFGBQZFXu3e0zIPHg42hKRBWwqjFz
	GE
X-Gm-Gg: AZFdTZcaqb9O95CMt5IFAHI3QEqqrtpli+JKaB/e9d8Oi3iFlY3A3YpkBNVi0b0lwyi
	+VqVErN1MeF2qxVd43573UWxAN214UmP9uT1oRVz6sWAtS+BoSZUWLQZo6F6mBhF3odmroXqydM
	6mTuqqnGFiiK4PyENY53uiyWwOdDKxicGoj5tcdgiBSrZoDSodBmCh/YaDDJ2dwwrr8j/cxWMms
	1rQTN+6AXg+KEG+3QHbXjfFECuBf/mmB4K4haQgwquBzo50hchvU0kUrGLrnI+aubUGkZNWXfBx
	EjUHB5p1rsPIGHX524iR1QCwAP8VDMBdiIYTrVScnD8cn6r1LLRckfG66qZOzn9w81gP7YkqkRs
	BP/MbTBRZ0jTjCQIOplO4G97TuoWSp3ot6TEUFtvbdza7Djmz5hdXJcMSwYxfXEd+oVGRrQ==
X-Received: by 2002:a05:6122:362a:b0:5f0:2e48:e418 with SMTP id 71dfb90a1353d-5f056532cefmr980783e0c.0.1796833245984;
        Wed, 09 Dec 2026 08:20:45 -0800 (PST)
X-Received: by 2002:a05:6122:362a:b0:5f0:2e48:e418 with SMTP id 71dfb90a1353d-5f056532cefmr980750e0c.0.1796833245506;
        Wed, 09 Dec 2026 08:20:45 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597c11737sm91144566b.54.2026.12.09.08.20.43
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 08:20:44 -0800 (PST)
Message-ID: <3ff3cc25-dee1-4283-9789-788bb387e395@oss.qualcomm.com>
Date: Wed, 9 Dec 2026 17:20:43 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: Add PM4125 charger node and shikra HS
 phy bridge
To: Raj Aryan <raj.aryan@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>,
        Rakesh Kota <rakesh.kota@oss.qualcomm.com>
References: <20261126-smblite-dt-v1-1-0f4f4401db3b@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261126-smblite-dt-v1-1-0f4f4401db3b@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: Q1520QWhxsv2cQ2p1r4Y2hwMnVKX5t2B
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA2MSBTYWx0ZWRfXyMgiZ16Ljy+U
 TUDAKZeccuW53St5qRRgcuZhPvSxGg0noJ23/O4CD28XyGKWPohYpWVUdMHQkvTT481+5IyBSav
 tpvbRB4F8Gl7U62Fp3khTQUN74S2yLRNjKePZauFqbqqAdPMu1z4ddxgVLt+GEUDu/DsRD20cB2
 N0V3jzsqvs3mKvIhkFlBj61QDj8JdVQXQSr9CJuve4g92qXwkGM43EDaBtYGAkAJrhiGAR5RdJ3
 5CnhZP94mYZo8W/THFw9Ebx03LgQfJhVUVBsv21q8sRw1mb9miSRJgI30GOe/gMV0vuAbRaJnCl
 AvDtW1jMj9VFAZa1uAm8IXlIu3phCBxEYq15+3Z/z7omOZu5BdI24mjJTiNq3bAKUq7nUp+gh3n
 UvqHb3GKBu2eLTFXroffch0K4aF20xGdl4k1slSPgd8VT5UZrFxcca0ZpnX8gJS4bZv/KFVHJS7
 6/FduhicKM+RZOo2BAQ==
X-Authority-Analysis: v=2.4 cv=QYTzLcbv c=1 sm=1 tr=0 ts=6b197fdf cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=IRDUBlICDXUvGXOiSUsA:9 a=QEXdDO2ut3YA:10
 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-GUID: Q1520QWhxsv2cQ2p1r4Y2hwMnVKX5t2B
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA2MSBTYWx0ZWRfX4w7S3B2rzPmP
 SxNEgUMXIH+rDI4A/RUyQ15kmAn8FPFXuzDibHNxFpHo6I0VqYWdkt563Y2Z5BBOFl73796u1QO
 HSJ7SZtALROqtMNCy2JH/D77m0NqUL8=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 impostorscore=0 spamscore=0 clxscore=1015
 priorityscore=1501 bulkscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090061

On 11/26/26 12:05 PM, Raj Aryan wrote:
> PM4125 integrates an SMBLite switch-mode battery charger. Add its
> charger node to the PM4125 device tree and enable it on the Shikra
> CQM SOM.
> 
> Shikra's primary HS phy endpoint was wired directly to the dwc3
> controller, leaving no place to switch the USB role at runtime.
> Route it through an intermediate connector/controller port pair and
> mark the phy usb-role-switch capable, needed by the upcoming QUSB2
> charger-detection work.

The 'and' in the commit title shows a good boundary to split
these patches on


> 
> Signed-off-by: Raj Aryan <raj.aryan@oss.qualcomm.com>
> Signed-off-by: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
> Signed-off-by: Rakesh Kota <rakesh.kota@oss.qualcomm.com>
> ---
> This DT patch require driver and binding changes for SMBLite extension
> and charger type detection to work which are already posted.
> - Depends-on:
>   https://lore.kernel.org/all/20261126-smblite-charger-for-pm4125-v2-0-20656509518b@oss.qualcomm.com/
> - Depends-on:
>   https://lore.kernel.org/all/20261111-shikra-qusb2-charger-det-v1-0-5a9d919c66b5@oss.qualcomm.com/
> ---

You can get the PM4125 charger node in without having to wait for
the PHY patch. I'd actually prefer if you sent the PM4125 change
in a series together with the charger driver.

Konrad
