Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796120921;
	b=fcuu3drLoX5zhX2Ycolce3Iq5YHMsi15uMpMSGWlBYPzdI2Spix9O5iDStgPwzTu3u4F
	 dMv7uvQBcM2dLZcNFvvNvOP2G3V8Q1wd4/uTKd7ePbeTS8CyDIzyNBEPbnMJDDIATMX53
	 UzgK1G7IPxRtJDF7lMzLSWggslC05C2uNnY70JVeTEdpdjM5u8QqmMU6iEYnXhbMX+aKe
	 03DySz92/rhs5GYVYuU6ZHWfB1FOqgjQe2rnkMZ8BvvHJwpaCRNYUjlcLFRExOGg7fe/b
	 sJ5RbLZfSDsKybOZtOVDalt38r1XihBXQgqc1hRHVTUlOwBMnK9QS95rmBSLKsBs/oA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796120921;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5OkYG/oTn0/+sF2YU5gpBzmdm3nh1k0+CfuJ1aWP46A=;
	b=H/TTD5zwwa8qwXtpGkgmtPfdolkgP82VaC8MaYbuxcRKOXib7xQDpf7bscmLJNeiBO0c
	 xKdqYZlNEpGmq/bTvL9c3VD7pYAFMV1k9NnfCRH7WJi9UzCvqjvc39NlCpzuHCTf0s/gM
	 8gIYPyeQTkP5sPcohZAhD/7TAPAGQafUc9PWyzwVx9Gsd9S+/MUmP9puX5SLVl1rGrK0z
	 IepxiFTzv9iyKylPlCojgrQxpjrSHLRJok+MDPcuAvvVmyvpVKT2QOshNN5OXXSF2Lgmw
	 fsb+Y7GYYVuj5bRMoQP4s/8+E303Sm1miV/Rfik2UfCvkQCCqxbqGs3Z9Ybhju+dXpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ldpFm3bP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Wtugh3Xt;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83478606A31A
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 10:28:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83478606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ldpFm3bP;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Wtugh3Xt
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AQ71X3856881
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 10:28:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5OkYG/oTn0/+sF2YU5gpBzmdm3nh1k0+CfuJ1aWP46A=; b=ldpFm3bPdjHcPFHF
	UN5hRAs+10dE1LSIONKokoMM2EpkMpW15BCtcOhrHfTTMGKectOXJci6XDgeXP4j
	YhNVL2AsK6+8/tjr+d7FPfCTc9PlIamxmZ7lqbWodWr7KnlF8UODKlf2Ys3bUiA7
	UFQDrd77OWOw+qQEHGHH2Pi3sSAHM1tL6D5xl+PBEB1FcQp5Gt5AfP+hux6xvl3Q
	0nelV1Zs1j9UkpzkWKq2sDDrX0GQs4UmIPJVPrd3IDub9ZI0KZJFqYJgPZxTn/nD
	+TYeyfTrvU+wU+YT6BscR1IAa8vsierdGTzxA7zAK8+wZ51o3PoKxjTUBtD9MrEZ
	jp9elw==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9tng0k2q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 10:28:39 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-92134a35ec9so12780236d6.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 02:28:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796120919; x=1796725719; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5OkYG/oTn0/+sF2YU5gpBzmdm3nh1k0+CfuJ1aWP46A=;
        b=Wtugh3Xtzj90f9HcFMAIyZuQAsatgNrwnhjtT28Iin/btC9/w3ivPnHNbLf8iFpfEg
         vjIOdfMbZEwTFU9Bz76KV/V9SMsfERho85GmQh3rWCJN7Gg0735T4D+edS7vaUFxiOO3
         wUprRc+ynQA5OLnKO2UagFxbIZPepX0GVpFdgTo+ELwZa3HLRzdpWnO7gkKLNzHMneff
         QqJvknKjW0Lo8XXXOl2s3yYxhmjCnohZuv3aRDUotr/jqYdyAYQvKO9eLHbfyVtjJXlV
         EbuHSiW+NokdgOX4uTehm5RDFY6clzibomsrHD5km3x/zWfAPCzD6lYxe/8OQ2QiBfhU
         akbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796120919; x=1796725719;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5OkYG/oTn0/+sF2YU5gpBzmdm3nh1k0+CfuJ1aWP46A=;
        b=vED74K61amZr3+BTIRga5UGHYZZiLNEHRCYfThkNEu26ZhzWdEteJFc3IXyl9ie0sX
         EXcwH19llzWNKYhrM1H1I16fEHKZ3xvLXXd26Ri6EUmrHWAUeU4Y0fHx4VDwzs5fKwW+
         PTL8TH6Hxi8TufZPV9WapOVz/61kN4/yCowoWZw6444/JCc8DS8RyDdhR9hmVq4oeCqa
         +8sfsk4M8Mrrd7LOiaW3keyCvKKcApOgsPqXsQ0/E0gcZ+jyccALqCnaPau2BapLbZOd
         XLnB/giBLgB/K3b9We2T1XGaaoXfePC94iNzEO9vCFopjWwoeM/HoFW6OjTSEClM4/oZ
         W+eA==
X-Forwarded-Encrypted: i=1; AL+hErEWqBmSpw2nsCPxEaXu3xcVSjWYgdeaipVqGDJMTDZ3yZ8wcBwIM6oR/UiftTRbfUMoVr/gdaEBNzJWO7JT@vger.kernel.org
X-Gm-Message-State: APuU4Z/LZszyjsGlZiWyQJH9YsbS7VYlYsiT48gudwgHWo189ZtHs60g
	AjtXesVhuMjYrFW0mYCw/Ca/m3R603Tvt3ogiFr2H6Qugny4a+iTLvBTvEu32+njJmJzqk5RVD6
	yCRvi7GKFKLPQmQfqr3YHWSpyYJ4BOhDuLkhT5N83DXjhiWNMhh7VWz3P3R92Epni+OiR
X-Gm-Gg: AZFdTZffUvoQt8IigmD8KQReCCLapiiG5ytY3+KkvQWUGH+GmPsjcu66zvXBv86AzC1
	CdIqbZ8qx6xaTFpZa8XfcNPGD+bvC/4OLhFyRMQkh9dDDH7OCytf//a/xXqzrSxIEzC+Ak/IaKE
	XE+GWzLPexyl1Ky53EoY7ARabYxCq81l/zR5Zq1x3phYyrmk/FNuOiNZrkwye0+SnCPGIbweZ4Q
	38DJFnRbE9IqyAsitEvng7ZHLG421mdg8o0nspzOD2kK8xKtnWMNzMBiXQaHxbKvwIJBWT6ISlj
	OxN7NcISDF4e4sJw/vNGNEp5WQoHKVV1aYyLC/RA4UOIcVz70MBxpILTt7zxEq2Tdr2PXm9Zerk
	uzVDQ+d2eNiycIaGMpWizXfjFv6meCjoVeusOpy3SG4P2PSCLMZxScNg0lO5vQkNFHCYQ3g==
X-Received: by 2002:a05:6214:5294:b0:921:eee:a7d1 with SMTP id 6a1803df08f44-9213498a735mr879174696d6.1.1796120918517;
        Tue, 01 Dec 2026 02:28:38 -0800 (PST)
X-Received: by 2002:a05:6214:5294:b0:921:eee:a7d1 with SMTP id 6a1803df08f44-9213498a735mr879174136d6.1.1796120918103;
        Tue, 01 Dec 2026 02:28:38 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513b00117dsm1239579966b.80.2026.12.01.02.28.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 02:28:37 -0800 (PST)
Message-ID: <e889490e-a2ad-41b0-94b5-4602dd70ab73@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 11:28:34 +0100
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
Subject: Re: [PATCH v3 4/6] arm64: dts: qcom: Add device tree for Lemans
 GearVM variant
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Deepti Jaggi <deepti.jaggi@oss.qualcomm.com>,
        Shazad Hussain <shazad.hussain@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
References: <20261031131042.1200862-1-shengchao.guo@oss.qualcomm.com>
 <20261031131042.1200862-5-shengchao.guo@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261031131042.1200862-5-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: kskpp5o81HZz0yvbMvKg7Csxd1KGr7ef
X-Proofpoint-GUID: kskpp5o81HZz0yvbMvKg7Csxd1KGr7ef
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA0MSBTYWx0ZWRfXy4j7OlCEj0/0
 Vlez6vCRNfQK1mklINfJxeqnpFNjAd2uuEz2dFnK2G+j8Yqxj3V9B+6SxMigM6uh7gRLIfs2nW3
 +BhUJOwl/TYzRdVkoYvoVNyr739o2VKqrru6b91vOvDkqLcKflTAYPdEEdofJ+e5XfPENpWirIX
 burDHyV+L+RQlCBnVxgTiOQH+khFwGCUL2KDI7ulRP8FtT9EnpoE/3stGslCX2p8VEaDnicj5pe
 DUzWmENhDfrDtVWSFO7QoGOc7ikPXemWlzGlZ1FEFwqXVb0GXSryuyLurzPFd4lYkPSI+hkOUPn
 QoLPy+ZoZuNx4e5aHwclwHbQYucvflfJvMPVzFjBAdgXUI+mg8fTIzvABk6cUDjPE/gDEEC+a/j
 KNGEumsp2UxfQtLDKzhl8DywhA2wVjbOv1xK2DeXOAMBCk2coi2vMcu/1xrkrJjGe79snxKmwXm
 t2LbuJRnB+OOPe+oXuA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA0MSBTYWx0ZWRfX7ZmlicDtiKNw
 PXVtpB5YiqxvVgNrGNDwrFozL6fQ0uocktzZ9BWBvkPvASNQR9KZYL+SsY5HHzcW5Qf/YJ9fj4s
 9MUHCGStsmwtio3/3Yc+usBtzQhNwe8=
X-Authority-Analysis: v=2.4 cv=O5ysLx9W c=1 sm=1 tr=0 ts=6b0ea157 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=w0vDVdmFN-lDPksOSRMA:9 a=QEXdDO2ut3YA:10 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 impostorscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010041

On 10/31/26 2:10 PM, Shawn Guo wrote:
> Add lemans-gearvm.dtsi for Lemans GearVM variant (SA8255P) that utilizes
> firmware to configure platform resources such as clocks, interconnects
> and TLMM.  The exception is the TLMM GPIOs that are directly controlled
> by the kernel, e.g. PCIe EP PERST# and WAKE#.

Sashiko has some valid comments 

Konrad
