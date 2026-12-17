Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797506332;
	b=LrHi74BL4jdhzXabrUbLiaCUpEJEhB9ticC4uZafu1d4Xf8lFq9q5MKiuYyqyL6W8Cw4
	 mrd7kp8YzDMqUSM5c67/sWGtFlsHAVkMV4elKMzZ8MNLSqP33jMKjR85CvF2Dmk6uTbp2
	 4ZvvA47/k4SGgEgvckXO0ytpj2ATP283YWwhHueAMjPKQd7SQ5QdEWjMOfimDy1hy7nrW
	 GefbEFrK7B0blZHhn93XZtaT3alyZB+hTr1r+oN+BYbrygE33VDI5fkuzSWP6hcIAQWZu
	 nDXQj/zCz8/ps2jZTkohCtYGTT96mvffvhX3NtkwfQ5b6P2UYERad356w+D6b/XNy/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797506332;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=aHZC6VbY3v0JYsdoB0GFpP4AGGa/HWkpyLd6XqCFm1s=;
	b=SgQbPBtuEe0GRiT/tAMkgbT3sr9tq+MUGllknzTWRZiDe8rjGjbdwVxRaK0rx3gG9crU
	 ntwsZW+2pdlYo+ryZSMVgShzd61uRNPcuQUK2iA6pmKNoar/5MW6ifJthJ6QbQrCyYc3k
	 4sW9Kox4pVZ3VwHd/Ij99GdrLOzP62OCqThp6IRQeQchFG9sipderGetbh5aojqI45JsI
	 cgs49X1oCMLHcdY49IViiYQ+98E093k4Vx0yza5kGOgAs5zwzV++aAUEfjoOUlGGfmLD2
	 vQMSy+CiRWHyZeysX8igDWPw9L5M5l2MSEsTA9i0EPsI4fBvd3Cxbt2ehpPkgSplgJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cPU1uCxL;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hSJvbqG6;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E4D0606A329
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 11:18:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E4D0606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cPU1uCxL;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hSJvbqG6
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBAx113258574
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 11:18:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	aHZC6VbY3v0JYsdoB0GFpP4AGGa/HWkpyLd6XqCFm1s=; b=cPU1uCxLBLMfmYvG
	2DonufGxzHomfZXkbsnMo20Sn/bJKCj6XOJ37YgopVym9YiPRUdtjb6baouIdg7r
	/mGRnpozZ1/xplqil5mSx3F8BQbcJflyxolGQS6IDsGNKwMKVa8Mg7jXbCrBKUBm
	+jspAaTEdUKnqF7PTOIHSjFVd9Vr68KTMUjdIY4q0KtAfpWmf9e72G7a+7+YttE/
	xGOBhmiWinFqmwXVlGkM3MJ51V+ltdOh5N30SaLor0qpbDgTI4965UC9T2u+xUMQ
	0X8HpHnsy3qbHLvqNVE4DtiHLm80eFSRytrOPjH+7tZv/b/SmWYIQUsmobU+exHf
	5e429Q==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01e3n55-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 11:18:50 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-94b3ed724ecso20098285a.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 17 Dec 2026 03:18:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797506329; x=1798111129; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aHZC6VbY3v0JYsdoB0GFpP4AGGa/HWkpyLd6XqCFm1s=;
        b=hSJvbqG6lAYMhFdxG/jxTpc/wgfMXKtTF61ELuy+pgcI2Q9VzyOkFJQyx0nu4a2tRc
         b6t4GUIk7tbwgugPGSpfbmn30YFPl73NTeeezuB9Vk2MzguOdLmW2YKxLNfJraY0aGbY
         ZLnyvGnVeo7qYq4qWX7PGIviRZOi9A4dWLmG58Fz32djlxoEmzVuo5ChxqHanpzFAjsd
         jpU6HbA3A+xu6aRvOkM11RA9/LNWx5Pn6HAeAv/BSOOU7zMjCBH/2iHl6MgASgA+aTot
         U/6BdRfXrzxx1YHuB0rA5JnDDGTpveutS44rYFYVPUZinv121eLca8QjS7W3sNypvuAw
         BSJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797506329; x=1798111129;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aHZC6VbY3v0JYsdoB0GFpP4AGGa/HWkpyLd6XqCFm1s=;
        b=Ftqx/GxLDWPDcPFPF4L9nwSte9hNhC+cs1cpBQRh/vtExaZgihrZ5NMfhSHaqgMuTD
         L0p9BLlSJEu5bjeRuvfbdJ2XGm3whTTkcpUR3Il5IN4RhVWfDEB6X2qQMiCoVpTmmHD7
         fFLGTUilKQ2OG1TiVZiXQct9fYnJE33dZPE01G8htwW2kdI5T+SJE4xRibCYMtCfEhNe
         zEbiM/Xxo6OVKLx2y+JBPID2QqvTM+9B/1m26QMtQ46G+wzKo5vc7F0luUlkyuskX+hp
         aLVElmCYU9MLm0Z/dFjOUHnEY/usWkMF2Qov3SjF9RmQBSBAQ0EsXsu1+92jxJI6M6pq
         5TnQ==
X-Gm-Message-State: AB4q+uGswUmn2CZhZxRNdQmpDc/5IjgMpJbwkDghha+tjCec8krcaIti
	2QVFtmUZ3fyEOwPYv2iILBYLMpSEudU5w9ZiQJ1RkvZx99JjCccfIagETURd+obEPxVYOsPIee9
	eNw8lenBx1eT4GSlO9yIFlMJw0JiyJYSuQrJVASZ1COblrV8GVu4exMv5cgrbK9BOvH/u
X-Gm-Gg: AZFdTZeepkLwedcnjFJFXM4zr1X4luiG/5TvmG+yCu9UsXZSMw2ctJGeuWVXj2donTN
	+X0CDbs1uhTpn32+SegXFVj7C7trezeEe336LEoDbfLAeTeN8QHa6CCowqx6ZyDBkFHyKlF8CFR
	XNHoikJ2uqvP2FizCvX3X/Q8kQExZngk92JLN3xq3ma26o6jPeLuNa61UVbmpbYnITDV9kUk//u
	Kl1ADbnkpLircMgSwXlBCajnoCXPnlIsn33VqqkZhv1Pg/WCsstcY9ywN1O8G5dlTsTKDC1sHnt
	UHFSJRhIRYlBM6Z/MJpMdcDFmKPieOqADIEvPAbqT1VKp1MfWqJnpqZM7R65avgCQYXoXY2V2bi
	0bIM9FTNUgvNZXLCovr4ijcFSxKWpYESUgreSMX5L/8hpTr44/ypzm6UILinkXxQaM9iyYQRdIa
	oQyEOj+A==
X-Received: by 2002:a05:620a:a202:b0:94f:5f96:ee98 with SMTP id af79cd13be357-94f5f96f1afmr145034685a.2.1797506329298;
        Thu, 17 Dec 2026 03:18:49 -0800 (PST)
X-Received: by 2002:a05:620a:a202:b0:94f:5f96:ee98 with SMTP id af79cd13be357-94f5f96f1afmr145030685a.2.1797506328581;
        Thu, 17 Dec 2026 03:18:48 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805650edbsm2740717a12.9.2026.12.17.03.18.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 03:18:47 -0800 (PST)
Message-ID: <886483b5-68cc-4618-9d57-754ec2615aec@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:18:44 +0100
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
Subject: Re: [PATCH] soc: qcom: rpmh-rsc: trace the data returned by read
 requests
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Mark Brown
 <broonie@kernel.org>,
        Maulik Shah <maulik.shah@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org
References: <20261217-fix-rpmh-trace-v1-1-b112676fdf08@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261217-fix-rpmh-trace-v1-1-b112676fdf08@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=NbFzRGD4 c=1 sm=1 tr=0 ts=6b23c51a cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=4VzG22RUlnnFqr8P_aQA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: 3itFEwNy4oRd04AfEpE-kjPJZzn9uAsD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0NCBTYWx0ZWRfX72g5bammZpAl
 amDPV9sGW3luUAuQesup+uhKRsqJ5isUQVjP5y+TlRTNOLO9+tq8GQUCa8FQvu4jEnbISH8DPQE
 eM3g+Ok/PnraHxx1N2lp7vHGvgjc8Ig=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0NCBTYWx0ZWRfXx5SbEAsorMV4
 fvu0RkwBPmWwVVRAnkWGtvZFN3LW3OTEoh8kyF55OpOJOjqpjipIWuJlYpPDUwV0D+BovsML4/T
 S5O2hYnX6rweoGZsIFfJOOdUVESx/K2nr7agl70jBiyVa1OLTqqi7FLkYL7sVTI0NOpaDNj+fU3
 0v/2vu8KFFcVx/kNJx9Cy2WKUDYSCqi8qgyBIahgdijWoGtMJCtqhFe0kJjYyNbMPM7Oz+br5Bj
 T5xC1+wFO4pnLEx0vWqIc/LJmB8godR5tDevoQ/CEDowlxxWKfjG6RztNde5BCFesQAp/Sor1CV
 7LHbzwAjK1QvNhXT93J3ye9b63M3+e3khulp6t76uI4W56LK0kVe97Gvh/4xXzu6tF4u+UK9+UP
 K4g3q0W7vcJ4tyQoVibg7HxwHkJFj22P/UK8Vm29C/V3MiomNbFRR1Ae0iywBjNz06+04OutvCy
 AQEtEWX4poA01n+ghJg==
X-Proofpoint-ORIG-GUID: 3itFEwNy4oRd04AfEpE-kjPJZzn9uAsD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 bulkscore=0 adultscore=0 phishscore=0
 suspectscore=0 clxscore=1015 spamscore=0 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170044

On 12/17/26 4:23 AM, Dmitry Baryshkov wrote:
> The rpmh_tx_done event is emitted before the response is copied from
> the TCS. For a read request it reports the data field of the request,
> which is always zero, rather than the value returned by the hardware.
> 
> Read the response before emitting the event.
> 
> Fixes: edbafe65eef2 ("soc: qcom: rpmh: Add support to read back resource settings")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
