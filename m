Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798673976;
	b=RIVcUgjx0ra0xu65+OqX1VNiZsoaZq5rurtEC1Q/poIP9wPvOtUYSN5MOxyTpioUmAOA
	 g2y7yUlIs4xrZr/gM4pxRCXfptSelEA3M7l2r43AsTdULuztn3OeDeg2TrD9zbsiOh487
	 J7INQmM9iCF44JnxPqmrZ/VlAmza/DSO/GHxLl0LdhuLyXOzXLj1qk9kSOsB66JQtcv40
	 jfwCwsQzir72pEzUCMFs4lnQaf5asfmcHhFTeeDYk5kE/qhIvSH4N8GOJc6XmZpZJkiC4
	 EB6XOnM12dTnLGHJKo57J9DW/aBluNlFyLIg8VZWa0sk1spKGWwCpD/oMa+ZaWO1amQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798673976;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=qCEp0OEBewpi8Buj6+pT/pzjmE6nebG+EvqZ/OFQwpM=;
	b=0kvPGps5csjn/KwcpHAjqzBwHSdiZ0XMYmeiJORQMX0C8eRrXGzq1sB2jRBLNtrbh2yW
	 BBUxce2RRTkInE76AwXeHkwHinYA3dMHRXhmNdxIXe+9yBD8wGShS/m0KEsjg0GCgVguS
	 ddMNDwfCNOMTsQL+O+w+FPgMYQnCXUwN//ayJOS/y+ZDLJHovKbO6r/6cNcAcrDVjps6H
	 +e7vGcdjGOwZAQ6tBzplAJKbr86J+ppFkgBJ6qiymFDubl7TyTjsV/MLO69dImYRfHUAi
	 nNydiEVWvFchXnrG7ySxnOTjuin0+OUeB/49bz/Xt7JKtbIEk+mdrmFLqrKaFChYMkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="l88R/nVe";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MbuFGfzU;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F600606A31F
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 23:39:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3F600606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l88R/nVe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MbuFGfzU
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BUKpBQL3190426
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 23:39:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qCEp0OEBewpi8Buj6+pT/pzjmE6nebG+EvqZ/OFQwpM=; b=l88R/nVem1elTrG5
	pqC435SRBawSaDUjPuslS3u/j+02Ng8J+Jwqayyp1a39a0jSgLZ/LMaoSkVQjWuA
	q7KeA9gd5J00btOzUeEIS5o47VXprC4hOxcU0jlhUL/afy/YExxqjlXjPwP6DzEn
	3kNtiOKNXgJ383X6UKfryGzyQ3/Lbsy0FimNfDr3nVTYFuhv1sO1+A0eCKyY6rZs
	DmcgBbvxM5nLuFH9QIoRGQf960b9ugu4tcpMvK7FJ65owPtbO5DacsO5NEuvRruH
	ec/Si3iQE12T+IjcHTr1nIq9guvwnQdQf4gWqbAye6FHcNdW0dkphKzwOwuOKrSS
	osH/5A==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jw9bx89fg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 23:39:33 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-94b0b5cdadfso1502498285a.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 15:39:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798673973; x=1799278773; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qCEp0OEBewpi8Buj6+pT/pzjmE6nebG+EvqZ/OFQwpM=;
        b=MbuFGfzUw+GtxUgA0N0EglyUW6oqaK8INmwFxVBhgBFQhI1pFxCf8L3ai3jLkdQEja
         yJVKDgkc39BY+ECj7BzMtNh2slEgb2KLkbghIg0G2NakUbML+uPZP7sCvJTevZtG+n5M
         5Ja0Jr1jtgm8JgCaW64JiKrxiRVgg5JaNcbRSZrt24Qp1cNUG3gwr+42HlOcuj6SqUxk
         7PzOr4oQGN70pXIRuc4gSkYHIReX9xLoFrhO8I3BIA8YlllOBQ+FlndJfV93IylcfSuX
         UX4gDpuXVWKYQuQdPPoNJpTf0SqBQ0ugNUI4MgdvcRYEqm7syxR763puT/8owLJrlmPq
         KkHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798673973; x=1799278773;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=qCEp0OEBewpi8Buj6+pT/pzjmE6nebG+EvqZ/OFQwpM=;
        b=mTKKkacy/95sjoPNXLtmmnnufDa/b3v60mnwymv1BcsNLyOY3YxBtUnpmPuqStKZmY
         qp9S7g6MC7ZHmu9KJVjYV75clZFFNtSxcOwYKV4+MNiZhY7z03aLEOM79glJ5ofsvcx7
         jmRX6aIq2RJeRl8BF0j7mRLy2qz3yQZMjRFz4npPvu3VncXqNqGPaOQuEk8q42c90B6D
         fC77aYGIhmhH3c5hCeEOhXTo7CkzfWY7z0BVGMkc02FELeBwatRY/srskBtdRoOGt6lq
         Ie6XiOBLgiLD43SBL/OG1ML5JzXy7o5i7L83gKNjHOTU3kRYKLYYsTFhavxxoCh0BMPn
         wBAw==
X-Forwarded-Encrypted: i=1; AL+hErHWv9izKJU6oREI17O39c2IDAFQNUDTtcYXodHpGTJVinWeZUg6nURDrEdRMCkJKsiKgWIru5hKkbTrRPwD@vger.kernel.org
X-Gm-Message-State: AB4q+uHr9MFy0re6vHQlIS+C+rSYYz1/IPcYj2R6EgqIBLXmqe6Y7MGC
	Ni6p/i8ywJASLZCvVYwsc/H9UYMSfXM8fNmE7l/vdVuaOZv/PWOvxB+buvrfIILZhC88fjM+FMo
	lEk168JqOCO+Byg8ku2gWSaoFRingVyK/EaMSrEeua2riuiviohnW+HDRyVBsp3CklvKPE7T0Kn
	YiK54=
X-Gm-Gg: AZFdTZexNBKTDewdmf+H4yyxSG/aqjntFay/hnC1/cHRdh246ZWgbZx8/9H9aTZXbjD
	zQKc70wwJ/ZhRh83IYW5/hS/2RDj9adddo+pYuwhPrL3N+D+THl+zwUQBN+rAz49zYCuJT0JCVC
	mHC7GdyC+T00Dm8zLnJ3K1uIwwhCOWg2gVujDbcu9hX7vi8OCIExTF3B668cRVqSbfuDkjNfRse
	2wR3xN3xoV0uj0cY15n2lcONZj7NakhrhjWL1GwQxCKPDdXW38xIQHJJhk0puRfIXrIsF1otYxa
	ABEyfqZBLex1c5TEpvChqKklK6IfLle/I4pvqXlxeTt5MnpgzlojloWZ81i+zrssTUbEkPm/pB4
	mnPsdT/e8qMTbqYrJ5d1XKirR3RwlubpizoDgzDxmVbZzo6j+Pl9Y+olYFna/HWHtrg9/k1E/xM
	1UcAcj+GODDsd9dsS9PNZZpmpESuUCklNTmx0+j4ckIiYE6GPD/LNStNacfKoQUfCnaAmgpN11C
	UoBxHI=
X-Received: by 2002:a05:620a:2b8f:b0:953:c0d2:eb75 with SMTP id af79cd13be357-955a2ef33ffmr4800161085a.39.1798673973191;
        Wed, 30 Dec 2026 15:39:33 -0800 (PST)
X-Received: by 2002:a05:620a:2b8f:b0:953:c0d2:eb75 with SMTP id af79cd13be357-955a2ef33ffmr4800158585a.39.1798673972732;
        Wed, 30 Dec 2026 15:39:32 -0800 (PST)
Received: from tern (2a01cb0807de0d00b3e43f06996e032e.ipv6.abo.wanadoo.fr. [2a01:cb08:7de:d00:b3e4:3f06:996e:32e])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb0dd40a5sm810544375e9.1.2026.12.30.15.39.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 15:39:31 -0800 (PST)
Date: Thu, 31 Dec 2026 00:39:30 +0100
From: =?utf-8?B?TG/Dr2M=?= Minier <loic.minier@oss.qualcomm.com>
To: Xilin Wu <sophon@radxa.com>
Cc: Georgi Djakov <djakov@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Manivannan Sadhasivam <mani@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-pm@vger.kernel.org, dragon@radxa.com
Subject: Re: [PATCH] interconnect: qcom: sc8280xp: Keep CN1 and PCI0 alive in
 the wake set
Message-ID: <azWWMvTF3E5U45bW@tern>
References: <20261205-sc8280xp-icc-d3cold-v1-1-931b141891f5@radxa.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261205-sc8280xp-icc-d3cold-v1-1-931b141891f5@radxa.com>
X-Proofpoint-GUID: e40CVOzn9Dabbo-Uf8rMcfonK40cs-rK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDA5MiBTYWx0ZWRfX48pNVgIdWbm2
 PduVEluM96+VW3AXbg1vntF/yPSkrXGOMLyWhp8U1q2mFH/dclvPdeCvIWMNgn3c1WrJpTyqarL
 /vCea2daMIgF+trZWJT5vRPkH/YOQDemN9xFh2J6VQJvGvNxbV6hy41EG++PaIzZXhx8oQY3mxl
 WkrKG8QT4yv6bFHXp03EjNj34FcnCuXcMtV4H9j+gMaXKL1JkvXS546Gzkbdo5IQQ0oJdDi/kne
 lTAXYsMNawOGdTwSumDFtqwGog8fMjOGnTPcJH5CLEB4VcR0JOs5xe1G6d2TnI68kUx0w1F1sDX
 HPDMhngud3tA9Mj2gyxjgJI1Vt708e4bRgxFh5lZoe2VV4KIk5jaXHw8pcnjBXuYkNF30rctXbt
 7qDIfzUwEkFTFLZ0J3W1g5AhDI1tndGZYin71Pq22WfE66muecoPcgpirRmmqmztRT413dcyCBO
 AvlIANBbJ1i7ZFerpKg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDA5MiBTYWx0ZWRfX2rvVRZx+KW37
 C1iU+ioHa6aMRzQZcVr45UVzi27J80UW3GOa7L+z5Is/ut09oUB3YQTjsSzPyV09hOtDNsivYZd
 jXOewVzLgqSDDmLssQ07HV4UXLCth9c=
X-Proofpoint-ORIG-GUID: e40CVOzn9Dabbo-Uf8rMcfonK40cs-rK
X-Authority-Analysis: v=2.4 cv=e9qT2qp/ c=1 sm=1 tr=0 ts=6b359635 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=9MhusB8KXfMa8ba9QJkA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-30_04,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 spamscore=0 clxscore=1015 malwarescore=0
 lowpriorityscore=0 impostorscore=0 phishscore=0 priorityscore=1501
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612300092

Hi,

On Sat, Dec 05, 2026 at 11:39:58PM +0800, Xilin Wu wrote:
> When the SoC leaves its deepest system low power state (CX collapse and
> AOSS sleep), the secure firmware (icbuarb_target_d4_exit()) restores the
> QoS and safety registers of the aggregate NoC, including those of the
> PCIe master ports, e.g. the XM_PCIE3_0 QoS generator at 0x1712000. If
> every PCIe controller is in D3cold, Linux holds no vote on the PCIe NoC
> (PCI0) and its configuration path (CN1), so these writes hit an
> unclocked NoC: a fatal NoC error, the secure watchdog expires and the
> board is reset by PS_HOLD during s2idle.

On a ThinkPad X13s, 7.4-rc6 rebooted on resume from s2idle. With this
patch, it resumed fine 3 times out of 3.

Tested-by: Loïc Minier <loic.minier@oss.qualcomm.com> # sc8280xp-lenovo-thinkpad-x13s

-- 
Loïc Minier
