Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797246226;
	b=Fo7AP0LMKO9wRAvefC5qxDWu4p7Nyxo1O3rK3i0F9KcsEmzacW94Jjpk31V18BbIvp/g
	 22U8ERQzhHdChL9vlu5CXUlWfy9Nxh5GzsSUcivzPqOgmTLMt20hQOAn7jU/3Bs8Feve8
	 B22Cbl9lRYq11XW7WMIK3jcSuECrPlFZvFTQ4v5HeRmg+9Bd1VajrOtVh0b+VtKo9sSa1
	 XSuGA+oKzmNFMqKFPIz1WjQ9Yn0OZMUZS/C7yzaaFp2fSrLcN9tMROIC2oFRjgCJZKdFT
	 km2y0aBG5e7y2GK16LGCUzy//GuWZ2tb7m78q7lLLhOLws2DzHis6WOFs+7BEhxS8AA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797246226;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=onqS0LeAZDbEFAJnCXPqKS4xPvGkuPkEbKQiU4WX+b0=;
	b=ToBAv1mQ45mjwvyzgnpYeCS+jOL0PceVB8yrDBmS9cPZTDnMGtG6wxIVXaDFxLTMuf10
	 2tAMFrBLNbfwrDsJfLtxJ6HP9b/vThuI2sB0ScalqBQ+RySvPvkoplUFG+sk0ZpsIzlo3
	 b719AazTQ+JclQJ39PYYpt23qAvTurAER0v5jFrbQfrJDXja10y3a1wtu1PQ/ykKOPa81
	 YiKew+izQzKDhk3AnmeupuDbCdXhS/TroHe8atILZJNH/NUOFyabrrirN+HlkyRkqrJxG
	 Y/bFvkmR0j2cmfljczN9sQyj3rP4NtpaaOOA7u4KxmJdPTyoB5GsIQFccv1gH1XOufg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N9kc2Dd3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="cB/s3aZ6";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCF76606A33B
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 11:03:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCF76606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=N9kc2Dd3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cB/s3aZ6
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEAmtXQ3280746
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 11:03:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	onqS0LeAZDbEFAJnCXPqKS4xPvGkuPkEbKQiU4WX+b0=; b=N9kc2Dd3KLeVwgdy
	MQs5m6oNY2Le9Xz83v6sV3x7Lp7c0kV3UW0uLpdUc3dKjIXdHTLARd9nT0xe+VDC
	LrFlwnZIItqFv1kO5qj7p6CmHQJRfbo5c3Wl1c2cCA92oC/b/rCT2gishWTv0ODg
	zIgmEejMfv4WEATF1wZQ43uxDR8rLtY6Lcx8MePBm8CnLlUWpJYYUc9IPMa1dcY0
	dKn9MizTUdv9CpETTMAmA0JwvG+exKxyCWA+pWaw9LJTtM6BQ5LT0cUV/TS/Dj4L
	7fX51NPH0TbcMcmRDdw/GaYKcABzByofH1n1PupQFWZrjvDKvpqfitxHS6aOZ/33
	AxlSrg==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf1kr1nu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 11:03:44 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f0383c90f9so38624e0c.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 03:03:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797246224; x=1797851024; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=onqS0LeAZDbEFAJnCXPqKS4xPvGkuPkEbKQiU4WX+b0=;
        b=cB/s3aZ6hd1WOKrxm4/0m0tPRBNrygHcNLPD5not82ZKDmaocYlK98pDXWVuU6OC8x
         sQJcOfkKynGCIwky+o00UgCJc2pIxrlTxnYDS8cc/j8HJOADrWMCUlS6q06TPGZ8pW7P
         1aoE1t5WDxMuO2SI3uxEWEOGSfEvyOq/lMlhT6fbwdhzNGuQYpeHFajtMTS80BSjCtJa
         3Nxic8qD4V6Y5mwlQzfvFpxsmII/E5m0A6zVWQm4MP2QMEqTtVNM9l/T4mzSiNuXJnAI
         7COvyv528nwSnL8wKMq0sX6h4QjF+aiAHWUVS8u1QB+buOX6bFfJti/xDJK1Cd5ygCP0
         aJxg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797246224; x=1797851024;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=onqS0LeAZDbEFAJnCXPqKS4xPvGkuPkEbKQiU4WX+b0=;
        b=qC5JHzQeFcn1KAbwWLnQU7OZqT42RohY1esHjS9+tW7pEs0Qj8MQZh+iKyyuZlZ3m5
         T9rawBNJvyKkkgFCP/PRswo8FTDmMEPgiFDw58TOTgRmQ7rpcN7xkWwYCl5nJA3Z1/8c
         dSvgdFNhDiox2RdOlyo2wY/UL15X1gZeoKcCIo93ld0n1/cqdQzTWuyTQzF4dpFd/QFS
         6piPs+dM1zKj8sTbxLrxzLQ/L2hjcMgfaIBDZEW6CcveXODLE8kgvaRM8+GfSA6tIhJP
         HU4NSolaAv7hmCdKXY2mpVKcP+oL24qkyxBXTHbBXjwzF0xnSN8IUWkOw6qIkm8AkVXX
         bkgg==
X-Gm-Message-State: AB4q+uGespW4Qth4t/Pz2FHohL7A/rm6uTKe6i6Qjs36hYvP8OxUU/5/
	zET+Kiecps4mOg9qD1YECwDlfGOdqQOTKFTd8TBRLZQahE1DDtZ/cZJ38r+vrWt+W3Y9vLeRcjC
	Mz22YwU1tbXn+VX7xGZvHR0RUOmzr7Pjy4Kl8PSt8WCoeQa+pyBHj8VwMt7i4VQLqa9Ku
X-Gm-Gg: AZFdTZdrrxu4ijTD4yXahFFTCT9eTNiHGaYAkadsS/70lHrM77RfNWEkq21dQjtj8G8
	GJ3bXme4BaXCSD3bKSAXW1cL9oraR1Ts9UznTU5gpkBpBXw9ME7dEx3NQUmOXRTo1onFn5j1ac/
	QGJKYKL8GF7OO2KcD4+qFCnuw+IUqL/T+NZsO3RDwwTwsDJ1q+FG74KqXoHai8hufZZgOr9vUMH
	BOz+160zVZV61GWek6YPWVj7CyeMcUelDF1pDIdogmi7T9/dDymszr8+44O/7m+NXASvujwd4dI
	6kVRD0/sinwSFVTt1OoDNgb47S20cKNS7jGyi9EL5YhyTL0OHFl1kJScNkRH+CyBbZXU/6CxsKS
	wZaNuCmxcLN0dv5aVrXR1STIcPi+xdTGnvxMz07gBHaAGXEyT89NTD8ZleSv95KrULcN1sE0=
X-Received: by 2002:a05:6122:8705:b0:5ec:b681:f4ca with SMTP id 71dfb90a1353d-5f17c9f852bmr3662390e0c.4.1797246224067;
        Mon, 14 Dec 2026 03:03:44 -0800 (PST)
X-Received: by 2002:a05:6122:8705:b0:5ec:b681:f4ca with SMTP id 71dfb90a1353d-5f17c9f852bmr3662359e0c.4.1797246223606;
        Mon, 14 Dec 2026 03:03:43 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5601681413sm162936566b.12.2026.12.14.03.03.40
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 03:03:42 -0800 (PST)
Message-ID: <fa4ee6b0-8da6-4b24-80b4-a0185fe1291d@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 12:03:39 +0100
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
Subject: Re: [PATCH v4 6/7] arm64: dts: qcom: sc7180: Add CDSP remoteproc
To: Erikas Bitovtas <erikas99876@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        cros-qcom-dts-watchers@chromium.org,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Stephen Boyd <swboyd@chromium.org>, Nikita Travkin <nikita@trvn.ru>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
        stable@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        Vitalii Skorkin <nikroks@mainlining.org>
References: <20261211-sm7125-samsung-remoteprocs-v4-0-6373edc3cf60@gmail.com>
 <20261211-sm7125-samsung-remoteprocs-v4-6-6373edc3cf60@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261211-sm7125-samsung-remoteprocs-v4-6-6373edc3cf60@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA0MiBTYWx0ZWRfX8TvuMeCPuL8i
 Mnu2KIzymR08fgUM5J2WDO4zuF9rPPYesRuAExFTN5KXoZKEzE6sojGyBEjA0yZFEu36GOmB8yM
 jM5pciH/6rR6zBExmlcDkRcxKcxMayuMTUOKrtLR7D5OfkcGYhtaEKhhIPB4l6+/zdOZrDj1Wmj
 scsLLoUZ3lRXuzPa6Oc292J3nQ/6xZiV+PCfp1IkGCcDrgcGceqyO6qM3Hwz0AZIig8vRmBChJy
 /KNStswDg8XiYdt1RJMCPfKhnPmOg1HeqFJWNTyC7jq1Me6dAQRscodBW5DnS5HWav4MvZoP6ie
 +//eiJZb/BpMnJqK9w5cIEkVSL2eyB75ye9BoOFVu9dkcv0qk1Qepi6SKO+DCIBKGVdHBW59kC+
 J8K0jaJ2fHVoUnrA7cXK2tlSfeZVzHMBvianIs4ikAUH+i4SJenMZK2s/hIcBqufGpW7glvVH/D
 Oc8ZOSyf342xI8jkcXA==
X-Authority-Analysis: v=2.4 cv=VpS2kO2n c=1 sm=1 tr=0 ts=6b1fcd10 cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=OuZLqq7tAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=Uc7zbK68glLzCzRwQ7AA:9
 a=QEXdDO2ut3YA:10 a=hhpmQAJR8DioWGSBphRh:22 a=AKGiAy9iJ-JzxKVHQNES:22
X-Proofpoint-GUID: BZb5yAV6zXh3ddJZGymZS71BTgJVyjbF
X-Proofpoint-ORIG-GUID: BZb5yAV6zXh3ddJZGymZS71BTgJVyjbF
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA0MiBTYWx0ZWRfX8ddRbevDsUkT
 TQcfqQDxlV9tEn6I3mTYVstwyjgZTdRFoEErGnxOLCXvqyYlH0eBv659yG0RPXWC+LY+j2lmlGP
 kPQpqWlAunboHSwZc3E2b9plL88c8Ik=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_02,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 impostorscore=0 malwarescore=0 bulkscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140042

On 12/11/26 5:48 PM, Erikas Bitovtas wrote:
> From: Vitalii Skorkin <nikroks@mainlining.org>
> 
> Add SC7180 CDSP peripheral authentication service. It is fully
> compatible with the one found in SM6350.
> 
> Signed-off-by: Vitalii Skorkin <nikroks@mainlining.org>
> Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
