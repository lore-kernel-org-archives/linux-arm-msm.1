Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797320722;
	b=Aral+2WJiVXDU7a/eCo41WtbkCFCbe+wfR/oIVfND7h+Emq/9s+rW36z0vgMhCyzPzY7
	 nYtT0lsmtC4YFp3nn9ZdtX2AzyuMNd26aKrYnvcv/xHbqIjonLgljEfq3FxXCqPu8O0bl
	 DDGBTjtdPvcU5ZgeesIg/oTdL5UoeNCjzF2f2qAUUlRIvYurDsSt5+r+IJTHJN/man263
	 RRoreyZi4eZdLcY2QQ4ix6mGc3aSr1fci/VVH8aKX14o5exGmuj+3Mu4OKoY1Bg2kxnCg
	 THyx36vvBdoWfQIZBoipH+TRxJXMCOKmsB5EaDXnLrHjXOTQG7wanSueOTekvoujtgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797320722;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=PooSCbw3z76MXRKks3ckiCw62+LQXm8oXijqkkiFl0I=;
	b=v6x+Y5cRqfF4DHTNvH94z4JVuwhrkJx6/NMUGdL/SpzWlXK/clU1YaFjiJTLoaX5zvKi
	 qfl0NFLi3J+/0+PFWJewdfQfc/8sq/WN6gSDo5Uxsf5sB5WsPkpDvzsB9aQUqGT5OiyA4
	 x46F6dWohY2T7SWwFL+RT4eCkoIq63kNh+AsGjchClX/IwmWJaNic5a1oqhj7JcUoBEyJ
	 V5x8sq3KTS+YiB1KMxsTeq+mcfiN7Jb4DR615uQi3zIuzJzePg2wT7VOo7SyiOb/b6X32
	 pPQvvQCokE5mhT65trTv0LELMIbWFze++2HiVFXiu+BTTrzZZQBPeeBJ2McbT5Ifu1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Kyq3c9Bd;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VOa+9SiO;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42A77606A326
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 07:45:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42A77606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Kyq3c9Bd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VOa+9SiO
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF7cquQ3917663
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 07:45:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PooSCbw3z76MXRKks3ckiCw62+LQXm8oXijqkkiFl0I=; b=Kyq3c9BdMdXBKA2P
	0yu1FzY3beQD2cPBaUczNoIILRZmQ21nkE4ALGB1H2DD01D/8ZU+I3ABxSr6wF1U
	9lBC0LcmCA7BoEAyGggsM+PkHO9/0N+aNV6EE8xDAAHntR0bj6il0uiun31pXt9s
	hw0gLEmYFOCeRMggk4KaBbdnnTTp3e6apTf9R4A6yy3ntgKKbgj3hATRHm/XfR9u
	YfrI6pwc75jF1JulpO5ih4cvnPKHcOAr2GnTmsEWClM9NAAPCHmnGGbWYE6dMwsA
	e7wUJfearTXt6HKTlc9G5IKOd/6xa4xxjDEtvcNWkFupjx/GMJ+WYKhdjhZwgbqX
	6Zi4OA==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk1bgr0tk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 07:45:21 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e4825e0729so605608b3a.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 23:45:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797320720; x=1797925520; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PooSCbw3z76MXRKks3ckiCw62+LQXm8oXijqkkiFl0I=;
        b=VOa+9SiOMpjhpnC68nki6xpyC/lUDytCOKcJbBS2YMZr1NYOyNJzxBX963GTFEG68v
         2ADKhjmiHPwKJr7Mx6XRFjdCnKA1tcbd3fY92KnEy7bAnSVO87LJ9ZYTuNb/WcLKmBI+
         3HU4TTTnC9SHe+8y/ghuLCAR2znTe8yb0KJVA1Ywnse0dN2ghk3krT7G8QHy7TeeGV01
         M00cjBjyAYojDC6NGqDEaWyzsg1FwdqHI4F75BpFDP0xAIqibnR3q0Ls/f4/5VPfMKSk
         /tA3pANpJ1eTEklLG0KvA1yYbfoL04hltJ3Ojd9ldtcUYyuE9PoHfGsZfgALMOYJNwaF
         1BFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797320720; x=1797925520;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PooSCbw3z76MXRKks3ckiCw62+LQXm8oXijqkkiFl0I=;
        b=PoDa2Ac77GCwnFMEPFewcIyjAZ9EIaq4bkDWHvRlk7+IvnxltIGggskctxRSv91Yop
         tpn4BuFqCPeoHS4XgksdViqW2upiUk/PzO8ViDoGisdo8W8i36xGBD1mFH0uFNPK2xo8
         1Cm+u6Ru3+zuMz545OOpGpahj/EZb+FDmYi4uT2rShNvjg0dk0sQkOWOWgpX7ccqNOVA
         d1Mc18H6lt2uLIgBJWzHRGCdPKrVwNfK4+MPGHdwCP2Cnb+YVSHde8Z4cLJCDGeL3W7Y
         QQYMMupTXza5i7Re/T4BQmY4cNZ77O22KMGtU8fWsgBnSXlrAKL1xDsYjmko5SMxJaOG
         v8Dw==
X-Forwarded-Encrypted: i=1; AL+hErEg1TtIVRwWsAWLWE6KNQzWGtpQk+B7D03bmjj81LBWfJNkcEG5VBluexCfp+SFUmRTq4o0qsut7rdUQuxY@vger.kernel.org
X-Gm-Message-State: AB4q+uEK8PIY85kvnI/0f/PKULkQvH1DgTtnlWPLkBi4y4CvMOETwxg4
	N89ONbf3YNfY5jEnYG2os+SpEC38jptfjZwfykEZZGiX4QeHmYj9WCzXcDb2mpKGKBHXsVh4EuE
	ygZ2y82FOQFZNCJuCxknXO+WXd/jdyqsR11VRWIQ8CtrpRqPVlEHscnBvZDk9TyxT2ZnN
X-Gm-Gg: AZFdTZdUm+ZnkIqDsD/ugP81t8Ryd0uIcwse7JhzFtDW99aTbXjqDSTzvB6PCRhjB0/
	PkDvKvfPc1g0nSnaxKNBU3glq13+0Qrs6OtLnLIkgTdPXYhd4vMI4kYVLweGV3fUi3P2UpQqH+v
	0Lk0ppMICBKMjCbxNDf9PMgSep+T1zI3HfcfnLZAQZMVi+OzpvdemBOp0HT9xQRiJzT9rsJLj4L
	H5M2XuZiPkPkyXgoBiy+SUb80E+lAl90RZrZ/tSCajROjVvWZLsVOIjyxs74i3i9tsNU8Gy0DqF
	0/00FchSDSDTvOpreHraHP2XbB2vKrzN0woB+sFE6BpiPMDE92hUcaQXF7eH2VUg5SHThyaGKQ6
	6dEZ04ecfLmlKha6zqNpBAAkmy4IiVPrnj5w8lMxwTODwH51RijNIjRL80S/No1rIqX5GgQjBbP
	mCqtvAua+zMMmi
X-Received: by 2002:a05:6a00:4198:b0:8e0:6731:e683 with SMTP id d2e1a72fcca58-8ef4f7e467amr1220935b3a.45.1797320720037;
        Mon, 14 Dec 2026 23:45:20 -0800 (PST)
X-Received: by 2002:a05:6a00:4198:b0:8e0:6731:e683 with SMTP id d2e1a72fcca58-8ef4f7e467amr1220921b3a.45.1797320719453;
        Mon, 14 Dec 2026 23:45:19 -0800 (PST)
Received: from [10.219.56.59] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1aede0sm1102775b3a.35.2026.12.14.23.45.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 23:45:19 -0800 (PST)
Message-ID: <4685a501-ff54-412a-b37a-a2c75ae3a5a4@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 13:15:15 +0530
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
Subject: Re: [PATCH 06/14] arm64: dts: qcom: kodiak: Use hex for fastrpc
 compute-cb unit addresses
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
 <20261213075441.37369-7-shengchao.guo@oss.qualcomm.com>
Content-Language: en-US
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
In-Reply-To: <20261213075441.37369-7-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: jPzKDXqlA3D8H1zl-hnRwgETMOkiFZbd
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMCBTYWx0ZWRfX/iF68tW72xqG
 Vc9ImC0PPC7/luCsJoXOkk2ccF032XanWyVqT1SasRd1VG2fumaC0wncxrwZgeKui470DtJfl8x
 zUfz7iPRyHsK3PCOrnb2wdbxtgSE10k=
X-Authority-Analysis: v=2.4 cv=X7XHu2Te c=1 sm=1 tr=0 ts=6b20f011 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=RUU-80SgXfBhImk50fIA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMCBTYWx0ZWRfX/KoGI830+lSS
 1w6M547sbguJle/gt0twI1N99L836zLZGQvSV410ARV9vGX2kjtJvwn/MD6p3BPmmTIDgBQRsTF
 S64ksVLwRNnLDyWcW+ziMScqNyTKBbs/KSXEdcMT/OKxUQo7nK/h61XK63c1VkjT0P3rVPSORu0
 iWytGUPOjXQgPftGmvLRLcWD0o5nAGuYr97SLeO4tIuRMaZy0cOa562sIBO5XZNybJob4NlJT7p
 X4QLHbcEffIyByfMLNThB4q/08HVFC0OtuHHEwlHqUa0BiaTv/fSm0DfbMoBnGOp1a1nIy782g2
 Jhhabt9Tps0PDYbQcBXW7SFivCSwRRZyUNPiCyP/wKV4xPjmwnDGzfO0XUmsYTLE6dWOJ6wRdsd
 QG1ePvX172wMnAx5VzDxMEZhf0WbL7gqQk8EPShklTd3o20i1X5ETRCN4mhi4yO04kmWjYdgut+
 zCq5rJBn3oinfDNgE0w==
X-Proofpoint-ORIG-GUID: jPzKDXqlA3D8H1zl-hnRwgETMOkiFZbd
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150030

On 13-12-2026 13:24, Shawn Guo wrote:
> Devicetree unit addresses are hexadecimal, but the fastrpc compute-cb
> nodes for context banks 10 and above use decimal unit addresses, e.g.
> compute-cb@12 with reg = <12>, which doesn't match the reg value.
> 
> Use hex unit addresses and reg values for these nodes. The values are
> unchanged, so there is no functional change.
> 
> Fixes: df62402e5ff9 ("arm64: dts: qcom: sc7280: Add CDSP node")
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> ---

Reviewed-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
