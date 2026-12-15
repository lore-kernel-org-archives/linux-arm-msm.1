Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797321051;
	b=hcocM60gkDVa3ta7leIx05eslscIDifbHuS3pEhP1Wbd6i54rDsHQvz48MqnSVgEDBAY
	 OnqUIt0uNwp1UnUK0q2c9b5xveZpwv5xpOo4431s8DNBMG2t65c20/icJ+iwHzlgifgMi
	 iKxGwcCi/36m7N3qnC1NDRtr7MloBnjXTSvkWtYd+r95d17AJEa1uWJ2Up6bWDQpJKPxH
	 uhXayabq+mWJpw5tD6xh6GPzmvynk+ww4GlJNXpvKIevsPMWUuVjm6mI1aPGjmrsEUCyr
	 8py6Fs/BdagSCEslXUkhYejQrAGToZyA4dvFJkcXi+NquRqXL1jNeb6yHxVOMtLOVTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797321051;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=hzUOAklgnU+hNBq06dEncJ+MMCiACErk22FxKXIIk1w=;
	b=3yahFw4Z1Vb1tSvbrwFDO9fw+GylpQTt3Y6xFu7BAiQAZmN//BYtAybODPXq6yiBWxU7
	 wPDDXTQva01v4KjH2cAc7C1iCrlt87PTRQxAk9VSLuuD4kXVpRXDYbo5mjVXTpIX7TPlr
	 gSauv5AoeW5GPCq2yJav7CIIQTO1MstjrMMdqaBvQXqewARf9fgPQM/S1x1/EPYiLYZQo
	 vJ1r6Nr8L0UWHHhENd3hb6Pr6hhjpW1FL+XVBXkBRWOTa1hKvx+A1xJHpn+dTTobmvfhH
	 /LL0tnIDZ/Dl2RwfRcp2bs1UL6ec3360dZ+9IsG6Svn6JUrOLCwnazES4gqXtIFZv8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cSD1IAvA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ez86da4T;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 324B2606A31D
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 07:50:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 324B2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cSD1IAvA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ez86da4T
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3GTkF3215821
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 07:50:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hzUOAklgnU+hNBq06dEncJ+MMCiACErk22FxKXIIk1w=; b=cSD1IAvAQm2Le4QP
	86TrCDoqJ5kK2kpwVXEzXWR69xGgTNCFIn1PNbsZjJugF+ovPeZvxKB/Et3KOoRC
	lGfu1fBfeOp0p66GUHesXKFka3QjDaapmkyYQszKRm231Yg0c0OWvfwLeC/ZPMaM
	ehFOsrR2Vx7pKFgkQlACMJTgzAY5YQPZE7u1KPmAgKaOsVfG2s7ENzCfZhQ0c3di
	WkFgrIajyChEnfTspcrriItE+4UqOC+jL1WLjecZpIGqhGXA+Zx9qgl09MSKor9E
	hZYGf6eKgopeCdIpJPt9Jzgpac9kL56whT15miSE7otRt5ARHr+X1r6//AdXj0fQ
	gKKDwA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr6gt0gn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 07:50:50 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b5c5797c3eso491107a91.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 23:50:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797321050; x=1797925850; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hzUOAklgnU+hNBq06dEncJ+MMCiACErk22FxKXIIk1w=;
        b=Ez86da4TkGCXWqpVU/CGjCqPxgifCsXH4A9iB48dHLIYVbIZZf8dZSV2ZXiqbUu4aK
         yi1U998f2ILG9weZSLXJuCHfYwFfUZ0TYI7rEUJvipNcze4VcginjgFtr5z5UCDlB0vN
         31ytk6EBaVPX8CnDqr1ioKyUaSTPS10/giQOQQmgfGkCVV29Dm3YfrK+YQgl1HAqbNu7
         U1kYeNEyCdTE/ig+mNL7S1XH7bOrrtGvWTxSatVpQ554JsSjQy3lsFc75UgYjoQnP70g
         X1R/mToS76RaR5LpdzdFt4mTWGeODSfLlmhTbMvk+qOBnpzilEDN9Llk7xwMWXtd/GHJ
         j5RQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797321050; x=1797925850;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hzUOAklgnU+hNBq06dEncJ+MMCiACErk22FxKXIIk1w=;
        b=0dIzXO9lSsadctrnibn4mB+2pSruLVbxMsokZ7xI67tIPb4w54loEVSWej5aY/pe2k
         21qvafyRAPfdsaNYHtO6PAW+74vYE02txSh6djgTnuRyoaQtu3D9wq0XaaAlG0EMfgp5
         JpH46eIIK8Lvhubj9FjfTSyzo3HPS663YeqFGoeKs+M724MFuF5pz95qFIyk4XeVZFtN
         F1h1Dwl/YsVVR6XGzsuz9HRn9tUhbQFKKj2ZcKOMzoO6v6QU+s965xQ09uycvpEPDf4T
         PGXN/KTWn68ugeM71wjjlNLkw4h79mkQmwYg14QMmEBVtzjKg5dLUP62WGq0ELidITyD
         qr0Q==
X-Forwarded-Encrypted: i=1; AL+hErEeF7Qw87ENl6BWbVzUhxKMDyUVMkGCNZ/b0uRzEWXBdPv5td45nSbwc2dOWRW2WY+Aauq7rRE6Y/YGYHm1@vger.kernel.org
X-Gm-Message-State: AB4q+uGon97C71vvP5f7mslL3ElqCNGOISqDs16B3dmvNnya1bpz1k15
	YAHXRCqqp3v9kqmG7UkX85JCbiVOFIZmW3GVK5/W+NkvYX2jWZc9J0pIRBnnvATZabF2FwfoGFO
	ODEb0HGL+NFig18eyGyc7BYe702UCTsOdWneyYHDbBDBg2g3lzMYUsmfhOT46QXa02Mjl
X-Gm-Gg: AZFdTZdQH6pW/QC6t+VpOTHJgOLolD36cfmRjp8XYh67qMYyO4wJKkADX9v8/u8WPyB
	yFHb0mUHBHG8wYW7i8C6RJYpuMDYxuDiHgZ183Z6KvVRDwzCNtmHzmsENJLmeTBHNcM9L4xi25l
	qatTkBDrWmJjvC9QAxBUl8SXP/ke24Je8oo8j7Atx6SLHchf4xug5WvT9ScjplgvsFZAxacRpgr
	spoY6SCiwuUyxT4xrH6pjTVI/L3bm8QGJOVvyVL61LVag5zCgT2xTyIZ+OuuhlFMuyil78bnqcK
	Zr8N7K8P7arz3+Tm+KUyc0S1FWp8jt2HY1UNzsxMKtVHh720q9EgqAZ7DmA/9HYou882GvojNyR
	lRaeV74em4PNgqL0jU7xE1vri9hRfaigAN/bddOurliC4hu1+KY1gnTWwD4zMBafJlCWrhRW5dm
	OfR6VJseGu8F1L
X-Received: by 2002:a17:90b:5110:b0:3aa:f875:3385 with SMTP id 98e67ed59e1d1-3b93137e73cmr1465684a91.26.1797321049993;
        Mon, 14 Dec 2026 23:50:49 -0800 (PST)
X-Received: by 2002:a17:90b:5110:b0:3aa:f875:3385 with SMTP id 98e67ed59e1d1-3b93137e73cmr1465662a91.26.1797321049499;
        Mon, 14 Dec 2026 23:50:49 -0800 (PST)
Received: from [10.219.56.59] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc421227sm13532789a91.3.2026.12.14.23.50.46
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 23:50:49 -0800 (PST)
Message-ID: <d2cd24b7-46da-4233-8a22-b5c836c88c4d@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 13:20:44 +0530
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
Subject: Re: [PATCH 12/14] arm64: dts: qcom: sm8650: Use hex for fastrpc
 compute-cb unit addresses
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
 <20261213075441.37369-13-shengchao.guo@oss.qualcomm.com>
Content-Language: en-US
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
In-Reply-To: <20261213075441.37369-13-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMSBTYWx0ZWRfX3gmwPOWcxst7
 QmwNCgsyoEfH9S2MR7PZlUfnffizfvfOyTqK2O7XF8sP9DzEKC+aznd2XdMvotZG0wjVF6rF5vm
 PP7RAebgBhCsiprYfx71CYX2RPsa3Tc=
X-Proofpoint-ORIG-GUID: ImrraMMzENlMpOWFWg28fedDVuuaQhhR
X-Proofpoint-GUID: ImrraMMzENlMpOWFWg28fedDVuuaQhhR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMSBTYWx0ZWRfX13+skzMZ0oYG
 LWzM7azHpU0xjEyzGuWjhIeA5b2W6k9zMfmm+bWWsxjS4aNG5kj4YGB+d0mVMjLWFIjHjymspua
 uyunwGzHFGvZfZDrgH2jVyJlCmtiko+rIL+ApKYbMgy7a2ql4BumVMtWzNQYFIBrhEU5ffdjcCY
 N4FflOzgJw/fHwqumESkrWAgrUm9s8h7LTmUunfdEtsqYnwk59ffIZBNNu10nktDc3G/5eregv5
 EdRYzmMr81JqpA49TD2a3FglFij0zi3IDj08lFa+WUkhJVnXFCa7a5+Pa7BC132MQJU7M8bhiZr
 ajvhFCdHnN26AntTkrJeBG2C4XXjVFCNzxO/Ow0BO74eBWWMVTECsWnWYycdUPdJn4X7zExVHBG
 DyAScDvtpyDxQN7K1DrEfpgbiVWF54TMphJOp2sH/Frm7IN/AuaCSePS0PyZUg1iRrS07wyQgva
 RybWyYP+yeWUA1llZRA==
X-Authority-Analysis: v=2.4 cv=QsbLTlyd c=1 sm=1 tr=0 ts=6b20f15a cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=S5PiqWD8mzybs5rDPlMA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 phishscore=0 bulkscore=0
 priorityscore=1501 spamscore=0 adultscore=0 impostorscore=0
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150031

On 13-12-2026 13:24, Shawn Guo wrote:
> Devicetree unit addresses are hexadecimal, but the fastrpc compute-cb
> nodes for context banks 10 and above use decimal unit addresses, e.g.
> compute-cb@12 with reg = <12>, which doesn't match the reg value.
> 
> Use hex unit addresses and reg values for these nodes. The values are
> unchanged, so there is no functional change.
> 
> Fixes: ff2b76ae689b ("arm64: dts: qcom: sm8650: Fix CDSP context banks unit addresses")
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> ---

Reviewed-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
