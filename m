Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797599197;
	b=B+zsjlz9VNsPzA0f2Hkk92Cr57USnARLYTohcg515f8ATiS20UqeVIkYAHDIycgEQKvZ
	 PrjDlFeNPPgV4YxLdtFtxzTA17w2/gSYltesyZSY99cerZuWyep/x9UrT3O7HHHVXqFpE
	 ZgWhnmDDFh6w16IH1b6cbXCVXTNA2L0g/N0iOqMp2XgCW+v3smY1NrLG56A+BroCOq8od
	 p6FhsrZgNZb3CVukY/MLWSegDyffc5sVIZ8NqP4t8NDWyB5AnnOdTMHS1L1zjTPbEWorT
	 5POhJ+zgKhbKoj6MOT28zUu9Q6VSrtSkRRSNHH779OXV1fwqsGzu2w7Q5rt0npmjw2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599197;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=I7N/nQ5+thWKo01O2tvUUT9YnAR85iXWT6RL8Qgr4dI=;
	b=nkrDwUKvJQ9xhCJhWXPDAEU8TPa0o2FceOsNOM/WxIUe0VCginFrN011guBYTG/bANh9
	 ZtTjyePMX1B6CTGh6GMpezML52aQn4bRxCpGASFPvnvSukfAgMgs3e48LnSQb4RUNEU2r
	 ypmchuJZXwyyNvfB7zyYcLEehbu4OZnMmR5++kUXwdWTXtQqXkIKlwAn5WplwBUO7WCTe
	 aAzaCtmJnEaWNDy0V/QeuckfMP+rnyguofrVXjIT9a828Ly1YA2DSlp8aQK8B0CCSDOdc
	 1taZcsR7pizcvmO6FpQ2fzsEAxa3gvaN1EbIOZxlcP4FzuA0GAMF0MY9wpbLkCOzT9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dCwQwzSC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="F0/dTR/C";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0819606A687
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 13:06:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C0819606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dCwQwzSC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F0/dTR/C
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBftYR2436781
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 13:06:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	I7N/nQ5+thWKo01O2tvUUT9YnAR85iXWT6RL8Qgr4dI=; b=dCwQwzSC/v30dFfl
	KpxuFsdEdPF7oGraOi6pJIV39L1hoHc9S+8rDkU0pRTLL8yANAXfJWJxuG0g6nf7
	eUgsZhpCdfRWeafy6Djyk41LH3FbATRUxsnlZD8fYVJm8hriylPT5jMLj3cZdPlv
	2s5/eMhlZJLLF872C04xgFHDiqEnKsnRSvZKhO3lbJ+GVHd5yUrVZCCDXtYV7fsD
	6re5DlHoNe4Q18viwcfeslkB1qQO+03XIBu7xVx+lLj9KLJN+CD0KzIw4vZQQM75
	7WORMUta/F0+uyczxpKRf51V8RKWQqDYTJ3u0S4pthhYqMd8QMrXwGD15snvO/Q3
	ngCH3w==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmt4a2rbn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 13:06:35 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-339628f2bbaso205917eec.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 05:06:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797599195; x=1798203995; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I7N/nQ5+thWKo01O2tvUUT9YnAR85iXWT6RL8Qgr4dI=;
        b=F0/dTR/CPjN8q7pfOxNJwJaQpsKJ4vCx0B4+JM+azChg4M7Jmu45vgddEi3gCr2DRo
         aMRdoU2K1xyZYm/1I7XpH0POiyB3ZbfMvURGOL+hX7BEKxe9WbX8ImD/SXY10bszGV0v
         I0e+Ep8MzJzTERZj53tOPrznPCh/l1IwzgigkPnP6LOH2SPoWOJe5XHtBlaL9sJM54zL
         EFmc5tDokcQH0fmn8HckKPJCQX083gGPz8Yx2+Tz1svewJLOrMcB7BB8yeJC1fIvbLc4
         nffqCGzPXsSDUUtimFfTxlKvLrL3VGsywOgb9L3fQKfmheNq5KP/RLF1q5li457oaAE3
         GZOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797599195; x=1798203995;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=I7N/nQ5+thWKo01O2tvUUT9YnAR85iXWT6RL8Qgr4dI=;
        b=A5ez7SUtpGlBBmwgVTFPOzB4+lYBd64fMbCWApFSBGjcKHQmCTIp/fYf6ivKA++hSb
         fSLpHxfksZMtn1jTmhlf0xbnRFm9Y/FWSKUCfi+XHXuzlq2Tjx0eE+DHqp6wMZJVwYE9
         Dojej4cptkAtzI1YpKQgmm72hE9Eow6ZImQ7H0LbxCISvTOwQOWlrHMD4kz5OWmNJnAY
         AjRTc+q4aEHmp33vggpY7jAkxvr5vgo5RIP51VC4wcwGqp1lV43mDFE4oIk3kQNUk594
         AbjF85zfP9YmUg87t+Y7ibBUiJENVjX+VUxp84NZWoh5EnM88f0Mz3kYTMTmyn5JSpEe
         mJCg==
X-Forwarded-Encrypted: i=1; AL+hErH0dbntUdKgoDFpQcL7O6shdA9xWi78xxBXn1cdlWuNx9TNwTny5LimiYWC6Cui3/slK9jqslFs9yWjb33d@vger.kernel.org
X-Gm-Message-State: AB4q+uF4dr5q7GkQVMkKs+Bs/kgkTiqi/25dClj9WiwknDTzRgLqVYD7
	hCQhpU3IOBhLnJoHSXBaj29VME4v8s1fFqT1vNUtzLdX61qpWVqf3mrDhsFs/svcUrvgAT29pGQ
	99OgkCxZSvML5jD3tJYiRVIIpFU/U/1KMFIgEVX/11DcfhAlPmOXiwQ6kAagYOkfqtxe3wfrWv6
	PU
X-Gm-Gg: AZFdTZdevD8KxXF6BTxpop51gdT7cpHe2Lp3DMGFxEZ+0ukR7k7gawN/QNvzEPTsDTh
	MYTgtewO3iJC0IGjPILwDKBpIQr6yoTWxuBG/0N9MuN3ZnxNUOO3Vr3auN6tZWaLknx2d+YSpvn
	JdWAnITMO53gjVu1HzytvrKA7hzmfNR7sA2S5DNF3FjAlNsQKI+W+0YfdegorCJFPb8JYVbJnoV
	2Ntaf/isScAevdM/cXDaea5YR4LsEyazdbmbBivt95SNcbTjcQbHSeNjHDaGc1fadFDiAC2lVTZ
	IxR2o3Jv9kJ+kVEftb6bLDsosjzOfOOoxKufeaN4QvNAc7eqdMVa8i9GOP6dyy1xRd1Qn92UBOo
	QB7cZK+8ZdrWcKvIs2ITEMuUhc2aUVIv0DgdQtGEz5m9DqtEtm06L4KcWsyxQsiONOf+UT40tlP
	rz2rZ/dw==
X-Received: by 2002:a05:7023:c9c7:10b0:1bb:4ee3:95b7 with SMTP id a92af1059eb24-1bc07b6dc6fmr6864591c88.1.1797599195164;
        Fri, 18 Dec 2026 05:06:35 -0800 (PST)
X-Received: by 2002:a05:6122:6844:20b0:5f1:cb96:99f0 with SMTP id 71dfb90a1353d-5f1cb969bc5mr586744e0c.4.1797598881083;
        Fri, 18 Dec 2026 05:01:21 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ef5ecesm264742766b.78.2026.12.18.05.01.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 05:01:20 -0800 (PST)
Message-ID: <997c4bf0-d1e6-46e2-a1a2-f4e23903f52d@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 14:01:18 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: gaokun3: Disable the cluster idle state
To: getfeus@gmail.com, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <CA+m4KrB1p2u_y92phm-xpn3up=kebi1OmiVc3X4CCdFzHT9-5Q@mail.gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <CA+m4KrB1p2u_y92phm-xpn3up=kebi1OmiVc3X4CCdFzHT9-5Q@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=Kf9HIgYD c=1 sm=1 tr=0 ts=6b252fdc cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=foaXouvCAAAA:8 a=pGLkceISAAAA:8 a=EwZssfJniK0XEB3xBjkA:9
 a=QEXdDO2ut3YA:10 a=6Ab_bkdmUrQuMsNx7PHu:22 a=lBkOZJTZZNyIbKe29SIT:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfX6Cmfhoq+Aii1
 6WrlDWHWTQYKPzbeYqbyP7XzqF/p6tIGRQUioiwsc8+X/B30P8ENjgLAUs8Sx/Ewu2QSQZqfoxu
 QPkZVuYbDTJPMrrrveqBu+s/3PPjOmoWeZTgv6eBlsbCPbK974sBiNAmDzGBuKOgLj524eHe+zO
 RKVDBLF+Lt6rihBeo34Lo68UVair+O1++C4mBa0PlMBFEl3GirsDXnISDO3aCgmdjJij4a3E3SO
 HXwkTJb3Hfx8gWl9cwyJTQFwoNsFRC3aKQFd51Q+QQCBdIESxXsNuX5oquoTp10rkAzfb8xvujx
 Rslt2Ze5gbmhRDx1NG5iQRI/B1lHQVPMqItx7LdK5Tn9v5yx+4N7HcwcnDpmMYj25bQRNuAONnD
 9/FjF/tHMolBHBFzR5YOJBjhW1W0DbR3iXgEj/4YdricLZYCt9Tc6a8FOM0WmiGvCI1/D5xfl4p
 4xhOdlspG/f7EQIWi6g==
X-Proofpoint-ORIG-GUID: pA7_ZuAQ8bft5wLdgDgPNUzkiSWOz_KT
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfX616sruaYGChB
 /zKS+iTNYHX6QQa7w2Tfoa8wVBTq6iro/ew0irCCR0kn9frqQXnHp7XP6vh9iMjATThJY+JbndQ
 dXCZxfUFbbOWiEb74RQbQ1hCqB50kcM=
X-Proofpoint-GUID: pA7_ZuAQ8bft5wLdgDgPNUzkiSWOz_KT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 adultscore=0 lowpriorityscore=0 phishscore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180052

On 11/27/26 10:28 AM, getfeus@gmail.com wrote:
> The Huawei MateBook E Go fails to resume from suspend-to-idle when the
> SC8280XP cluster idle state (PSCI parameter 0x4100c344) is available.
> In a same-kernel and same-initramfs comparison with the RTC alarm
> disabled, the power-button wake led to the boot menu with the state
> available. With only the cluster idle state reference removed, the
> system resumed in the same boot.
> 
> Remove the cluster's domain-idle-states property from the gaokun3
> board description. Keep the CPU power-domain topology and per-CPU
> idle states. This also removes the shared cluster state from runtime
> idle on this board.
> 
> Verified on a GK-W7X with firmware 2.18. Using the same local kernel
> and a DTB differing only by this property, the system resumed in the
> same boot after 5 minutes and 19 minutes on AC power.

Can you check if

https://lore.kernel.org/linux-arm-msm/20261208213516.3216-1-alex@ironrobin.net/

helps by chance?

Konrad
