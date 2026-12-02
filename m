Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796225253;
	b=GwNsoKV4qfwIiuGuOgPR2WKsvTuQ4xA3ZpIjCjwWTvudAggpksEiDKFZcF1GB2vQ9+ZA
	 n4FtZG7IJRAk+6iEEyCCVspJgV1+iDro3Be9huljW1y9ngekvbOc1WyZvpS+ygunuTGVB
	 hbr0kBkdJII7A5CUzhiBx1Om+KdRf8Ezyc3DrLwLpShTdyxMuaa+s7R7WWaa/gP9SMkJ4
	 T//PNkjmME1Wyt5q57S+nDEei9KtkCnfXW79E5P7evMzvYFPtMrOi9pfRGfRODIA2KHKk
	 UNbiq5z/AfnzmQUyUXSLCSqw/BgoZCqejdZAMmD3lRuEHsrBjE1Z7GyChxdk0XR62ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796225253;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=JuDNXQsSqCbUFDcB4A4sCPiEV5hXZbPzzKR+f+CjOKY=;
	b=YyC4Uv9SHKRIL6rngC7LnKecBbEsT/RRpmdPy7HfNrqv4N6dut/J5Xhje+dbAnmioWZW
	 hyRvt9L31zpHhq0JcxGA2R+AyLeomok3IPCFxrYt4hlfAHVAxkr032kuLt9VGJ/enZim0
	 5TCOT4BvmcpLgb5qcJ4E3Cb2lfWl0toTSv+HogwC3eCcY0xiv9uhoy3lybORGANkZOOHp
	 /Twg+p38VQBcG8kQwqTCmBx1h8WT4CwlYwzXRdxmjeyfa8g47PI3bm4ULxZxy8OxnmR7y
	 S6F8elAuBU8SmgKPZTkahYqoWAk0lzYBGUeTJBuoJfsuMRFzhfW92uIYjeI7Dhbf04Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XVyi7+ch;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Qcv92pMG;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C366C606A323
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 15:27:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C366C606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XVyi7+ch;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Qcv92pMG
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2EQft92604776
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 15:27:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=JuDNXQsSqCbUFDcB4A4sCP
	iEV5hXZbPzzKR+f+CjOKY=; b=XVyi7+ch77c2x2LowAEMqW9jQNEJaGHSu7G10o
	DoSO7+LXHj1rXqUr17D7oqdgtq8RAfsyRGzyLVfXb2lOTHgYducfzcQrdvfG1LyN
	weq5cc5BstP3FkjMFQoW0OYsC4B/T/kjL/j98QFUYatAAmVfeNXUAvETbWJZJXq0
	0a2HjHSfB3ulYDT1ZdcT8s4ksCA3VXYH5HW/ZVnKGV/ZV3n2ObRdl37yIPlDTKAS
	JHT3AAvqwXdUrjLhrQXb0eboWdZlx/4eHKCF6ng1H+hEJaOmZmo+8jkdzrvLUeuf
	6QJEDrkCr03xSql8oIKP3lSzDRjsO3gq/KtsLyuSn20pw1wg==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaj56h1p1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 15:27:31 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5eacc615f73so10220920e0c.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 07:27:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796225251; x=1796830051; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=JuDNXQsSqCbUFDcB4A4sCPiEV5hXZbPzzKR+f+CjOKY=;
        b=Qcv92pMGv/7U2XDygWXploHEK9J1eAvlm/mdbN2DdGBpAVGc+LzG09VROzETlB7XGZ
         4K5TTWQ6LZJj+uH4zHq+X6lD76vJjCJGhvL05+vzcfECmHJxwz/FNAfgFUbSyijv6JOE
         G4kqea6FlgTZIpO5MKyFI1NTLpPccJ7OEHe71ffAUo3sEVr5DLdpWZ/m4/9r0hSuErCL
         YBkuJNH8tjB/OgPFcySR58BdKioyxkRF2mq3hgqPozUmI4Ww10EvH5/FDtlbaTLpT17C
         0xAfA1IKjfJqUcWgW1QX4aH2J0cWgbv9vXSngQSbk+qCGdLdih3awbJBerCkfbajc2VA
         O3wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796225251; x=1796830051;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=JuDNXQsSqCbUFDcB4A4sCPiEV5hXZbPzzKR+f+CjOKY=;
        b=GOuGOPqYzYbzysKglZbzpPmBDqO3VBd1P1ZTrHLs5txCD+su4SrMGUBCrMFn8HhRcw
         OdVn0c4b9AuRZyssJTPE63qW8uB445Q3o+xg1ejqE0yR37wiMkZFiyOGht0l7j1zF6NE
         IUGWNNITj7L1zdTORRyBWBOTyT5I07dN4PcQz6aO616M8wUXx0/w3N6RygApOVgJGbwn
         nlJb/ZZUjRVsW+x4BPwHxQTxCCUwSw74qyGcs1BqGeUDbkeY4LAiBFQvgdJ5MEZMEj/k
         PZiYWAcC8uHQawsRe9dxm20zDAHRQ5/qxKDHaChfzzHnVbun3N2ccF+Hauo/0fW8L55L
         s8rg==
X-Gm-Message-State: APuU4Z+eqXLdEY5H2pUtqd5A7rS0Fj2SB7IXy9boZRDT4Wsd/6ju4fuG
	m9NyEI6Yv79YLN/IGSKI8ZsA3ArgC006wrm5iVy2K3ZnSleUI3rXDqhDeSh84R/WgkfkCDF8npt
	iPRLlKRSwxl7fGOQlc7++a/yj8ckOScqcYClawj8bh9gX2oDwRlzv/VmJD40u4wK6EPT4
X-Gm-Gg: AZFdTZfLtV+kn5oYilHFEGV1uzilNxC48bneufuvkxLLwPbyNWWIq6rIqv8f6erf9OS
	XNbMMUplR6BXidLaWyE9ejehLHLpancnuouDISlRUV/jcOwc9iHyUNtTlOW7DoFZob/+6Mro5JQ
	vvt+i9C+emydBupworAAgFH4zZoko1eMORbZ+3Grs94ko3ISkmPoXJxdSP4yQpbl59nR/6QTajQ
	pfJ/3cuBB6aAdC6pceXCJdrXwvrCmFUidZMh/GJ6LTc+EM0vYID1vrMR/Z4pxOUZ/l48EI2/EV+
	BdMPw45HU2eIMJyTDHaop8dLpl2GHXor7cpglhRPsE9p9xN+MxiW7Tu4B8P+/PlfdX3nttHyi9s
	hMuvckJD4OwN68gIHsJkvcTB7NH5G2KdQHnfLiIZodnGkTy5cE/a8CleVFClskiwvfZY5iRfRXN
	V7WodFK/qkfvuXXFDvxvVeNa/LryApY2mmiVQdnaX8Pvo+c5GcEhi8Mw4Iqh3u1g8=
X-Received: by 2002:a05:6122:e16c:b0:5ea:bfe3:6035 with SMTP id 71dfb90a1353d-5ee8aecb450mr27525734e0c.8.1796225250645;
        Wed, 02 Dec 2026 07:27:30 -0800 (PST)
X-Received: by 2002:a05:6122:e16c:b0:5ea:bfe3:6035 with SMTP id 71dfb90a1353d-5ee8aecb450mr27525679e0c.8.1796225249947;
        Wed, 02 Dec 2026 07:27:29 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb8849e598sm1127158705e9.8.2026.12.02.07.27.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 07:27:29 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH v2 0/6] arm64: dts: qcom: Add the Qualcomm Seca SoC and
 Seca Ride board
Date: Wed, 02 Dec 2026 16:27:21 +0100
Message-Id: <20261202-seca-base-dts-v2-0-43d1951f68e7@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIANo4EGsC/6WU227bMAxAf6XI8xyQFKlLMQz7j6EPEkWlxpqkj
 ZOsRdF/n3Lp9rgYezFAGzxHvMjvi8l2o02L+7v3xc6O4zRuNz2gL3cLfcyblQ1j7fGCgDwihWE
 yzUPJkw11Pw2ZVKE11yLQouc876yNr2fej4dLvLOXQ8fuLy8X51Tdrtfj/v5uY6/74YwmwFP+2
 qYpn6X3d1+vH+jiHDd72+l2szHt4iMNMHgKGgqokqPv22lavhzy04m97I9v/+Dp01Z/XkEOHaZ
 Wo2oJt4LQwQX0K+/1sW5XwxEHHCRxtVgylSQ3oz77+rwe6nadx810gsEA6JSi5abSZsMObRqeH
 98uxwriQtJS1TPOJk06jWfcGcW5hVIYlHO+AaXbo+2WGJInQgC3XI375Vuuh+V6dUN68UWdaGC
 1yo2TJOFeR9OgDRF9K82UWrkYUFD8TINCLlqTc675Lov5VLkvjQX6WkfzyQm34q4GRuK5hr8tw
 ITpf9IlOpiZLlbEsQhjdL0kapR7l/qlTZokF3bRCmWQq8EFSjMNECoJS5FymhYlsuwSG/rocnE
 qJUho1uu+dtDT3BlVxuwzILAqQu2j6Xc+FwkJFCCVxADMf7YgCs7dM7K+8pHYiXiwhDUYB2vSU
 SAchS32vwynqyGE2YZcY6qUk2utQYpdEEOxoLGmEHNtQOJiif5q8JzmzsFr8Sz9llkuITSwaK4
 3zRHEWLEvcd9wZ4CfNaDQPwwPHx+/ATIq49cjBgAA
X-Change-ID: 20261127-seca-base-dts-a2cc0ff3f802
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Yadu M G <yadu.mg@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=6764;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=CFcKkk9MdKH73PRHawBXkBV6rCCdJGDr1735JXq2kgM=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrEDjfrGmhM0hp74dCWn1eQEfQQIIAhdg0prnLd
 i58crjDeXeJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxA43wAKCRAFnS7L/zaE
 wxrrD/96WN3BxrdQeLXJXqru5PnAQ61mcHvTH2zzSkbu3uP7oCLlt2RjP4jScrpfDUd3/d8TtS4
 yUfi4HA5cJUu8/qya9WA6/RuDyqVswaTn5DfwR2QDaqxqskZFu3DMekGpP6QU1qe02n/q1KdI7D
 v/wjXQa12fM8uDgBRmA8IBwuUA+Mw1vj+cTW8mnCd13UyTGv++gKci1Ng7bTqi96MzsvcMoUDse
 eHT7GYUD1Dbjqb7p7L7VAughIDZmTz87fL66CGK9mXYjNagczIDwtAqcaBvcjV+quhkJHGt6Imx
 3szrZ+enGv6vO6qdxv7P2xPjxgvVa9ZgK6U+IahvkZe3rvH4LTiGwonqNJqx4pJfo5tvNVUYR9e
 NDV4krSnSTs3xeY+tlv0KDjoh6bS5NqlkV6RaI/KNKv/KeWp2sZrpMWmE/zTK0sntr8gdiGdSxV
 NYsKB/CIFKRLuffBTc60yGSEwFjq9EUbUkKRIBZTEAypLNHiX6A8myzV+I2mul6v+hNLpeFWsOV
 fnkzC2bb4somnOZ5EWK/Fqm5URY4XwVYPan3qOmRDPxN7IoWQoZPh4eBni13u46IYUlFFfKhkhm
 db/XSxPjqIj4ZaMR46eJgf8zvReV+YXcFgwnNR6iWg8ZfKZVixM7e2PxPxDzhHyNp1blbD5Q4kJ
 1umPOzxetB9kF4A==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2MSBTYWx0ZWRfXyG0N7b+X+0+4
 Dngbd3xBdpvxrfEUZmUGD5F3Drxq0NyX95/EouO2HGkOBG+8kKbxGkcQ86S4jRwfD4dUluh1Npj
 Nko/3kLEfV5xaONtTMKPhutB2VsBxTEyMrtEYQ6yNzJ3/kOhYQSlZP1Yw6z+tcc1qhSe89luAJ+
 18rQexloj5Jz1FdUCh5Hz359UsX05i2d6bEVcsEImNIZRz37uSuVqYEd9/fYuSinLmZHLZS+dCA
 iLzRZ8OYvls5N007TBjmg6ASe7Rqs2VqhOnc+shsmBWSSWeI34VPJu7Fyq8vGZMASNx2y6WJWKU
 oSUZT6rtXgMcAaYUlpLxfTz82rzBLzLMCLT8SS4Y0gjXocLEWzYyGnP1ObvLE+pn52YnirGOxJM
 TdczQdJ4vD706hz92/qxbeNlWbopPOL2kD07X0xJ42m76KFoj6hG70ZvDgsiKzQX4YVPxQ4qXG6
 UX6LEb7rO+cbm4ZD0bg==
X-Authority-Analysis: v=2.4 cv=OtXaWC/t c=1 sm=1 tr=0 ts=6b1038e3 cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=Jlj-Z2gMxNte3TgmyccA:9 a=QEXdDO2ut3YA:10
 a=tNoRWFLymzeba-QzToBc:22
X-Proofpoint-GUID: qvbfnoOCDocpW2x5x_P4hGJzW-q_je8T
X-Proofpoint-ORIG-GUID: qvbfnoOCDocpW2x5x_P4hGJzW-q_je8T
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2MSBTYWx0ZWRfX2GGJxp6P2dzp
 rw64y5o9l+YN0ueB8jCe0cMwDpzCGvi5pq46DpIZFxFQnu9BFvbSV7zoIoD9xU4QshI+rUlGahl
 8RxFtKrDLeM69U8Xp484VCHZHcRItxQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 adultscore=0 bulkscore=0 lowpriorityscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020061

Qualcomm Seca is an automotive SoC with 12 Oryon CPU cores that's a
slightly less powerful cousin of the Nord SoC. It comes in two variants:
the firmware-managed, gearvm-based one and the embedded Seca with
clocks, interconnects and PHYs controlled from linux.

Add initial device tree support for the Qualcomm Seca automotive SoC
and the Seca Ride board in gearvm and embedded flavors:

 - dt-bindings entry for the Seca Ride board
 - Base SoC device tree (seca.dtsi)
 - SecaAU GearVM layer (seca-gearvm.dtsi), where a VM manages platform
   resources as SCMI server, and the Seca Ride board (seca-ride.dts)
 - Seca Embedded layer (seca-embedded.dtsi) where linux is in charge of
   platform resources

Firmware managed (GearVM) device compatibles use the "secaau" prefix,
while blocks described in seca.dtsi keep the "seca" prefix.

All dependencies for this series are tracked in the b4 commit.

This series was prepared with help from an AI coding assistant
(Claude). It assisted with review on the device tree, bindings and
driver (formatting and alignment fixes), rewording commit messages,
and running the validation steps (checkpatch, dt_binding_check,
dtbs_check and W=1 builds). All changes were reviewed and tested on the
Seca Ride board.

Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
Changes in v2:
- Add support for the Embedded variant of Seca
- Add Seca to the SoC names in qcom-soc.yaml (new patch) (Krzysztof)
- seca.dtsi:
  - Use 0x02000153 for the domain_ss3 idle state; 0x0200c353 resets the
    board during boot (Tyler)
  - Fix the uart19 interrupt to GIC_SPI 587, the same as i2c19 and spi19
    (Sashiko)
  - Add #address-cells and #size-cells to the I2C and SPI nodes (Sashiko)
  - Let the bootloader fill in the memory size (Sashiko)
  - Add the qcom,apss-wdt-seca compatible to the watchdog (Sashiko)
- seca-ride.dts: Drop the unused scmi0 node and the status of pdp_scmi
  and qupv3_2, which are already enabled (Sashiko)
- Link to v1: https://lore.kernel.org/all/cover.1795517711.git.yadu.mg@oss.qualcomm.com/

---
Bartosz Golaszewski (2):
      arm64: dts: qcom: add devicetree for the Seca Embedded variant
      arm64: dts: qcom: add devicetree for the Seca Ride Embedded board

Yadu M G (4):
      dt-bindings: arm: qcom-soc: add Seca to Qualcomm SoC names
      dt-bindings: arm: qcom: document Seca Ride boards
      arm64: dts: qcom: add base devicetree for the Seca SoC
      arm64: dts: qcom: add devicetree for the Seca Ride board

 .../devicetree/bindings/arm/qcom-soc.yaml          |    4 +-
 Documentation/devicetree/bindings/arm/qcom.yaml    |    6 +
 arch/arm64/boot/dts/qcom/Makefile                  |    2 +
 arch/arm64/boot/dts/qcom/seca-embedded.dtsi        | 1831 ++++++++++
 arch/arm64/boot/dts/qcom/seca-gearvm.dtsi          | 2862 ++++++++++++++++
 arch/arm64/boot/dts/qcom/seca-ride-embedded.dts    |  150 +
 arch/arm64/boot/dts/qcom/seca-ride.dts             |   69 +
 arch/arm64/boot/dts/qcom/seca.dtsi                 | 3493 ++++++++++++++++++++
 8 files changed, 8415 insertions(+), 2 deletions(-)
---
base-commit: 7de7fb8ebb0c9ebc7ad6677974d715ee630496ea
change-id: 20261127-seca-base-dts-a2cc0ff3f802
prerequisite-message-id: <20261202-seca-interconnects-v2-0-627c7b0cc232@oss.qualcomm.com>
prerequisite-patch-id: 4e6b75239147eb16140d5c7b895f526c8607026b
prerequisite-patch-id: 96620675e2848010168e5e0fbfecc7904bbb271f
prerequisite-message-id: <20261202-seca-clocks-v2-0-31319fd8ccb7@oss.qualcomm.com>
prerequisite-patch-id: ca1fc9e600ef100497ad27ba5fd4391e892dd491
prerequisite-patch-id: 1a29be171ec06028be3bb759c450e2b027d3133c
prerequisite-patch-id: 8c49100f8935f74d2f9cac1ab9fbd79f86f5dff8
prerequisite-patch-id: d5b387ca1c58053f60cea2674ddfd2ff39fcd361
prerequisite-patch-id: 232ba6e4a06a1755d4151ef5168e10fa9f7a4daa
prerequisite-patch-id: 261071ed41a61eaf71447a5a47fc6e12160a27df
prerequisite-message-id: <20261130-seca-watchdog-v1-1-594de8ba2b95@oss.qualcomm.com>
prerequisite-patch-id: 7521e999effe91cb0daf91a16fc5248b611587dd
prerequisite-message-id: <20261127-seca-pm-domains-v1-0-013c28eafc5f@oss.qualcomm.com>
prerequisite-patch-id: 574c56d7bddaf9c9c4f37cb7283e802714e54aec
prerequisite-patch-id: ace336af09574a18b2a46c5a3b77dde6f4788a0a
prerequisite-message-id: <20261127-seca-ufs-phy-v1-1-75379cbdc641@oss.qualcomm.com>
prerequisite-patch-id: 6490287ea56a052fabc7789493734f78512af0fa
prerequisite-message-id: <20261127-seca-scsi-ufs-v1-1-4af7bb40c4aa@oss.qualcomm.com>
prerequisite-patch-id: c5579ff9f5747748cc217ddedec8fe0af7d86fac
prerequisite-message-id: <cover.1796221003.git.yadu.mg@oss.qualcomm.com>
prerequisite-patch-id: 70d1ada3c1c469119c3dff000f7420e6f49547a8
prerequisite-patch-id: 59910b1b105aa92816b20a522ec3d350c45b4002
prerequisite-message-id: <b6bc35c74ced4f495954cbdfc7cf1116fbfec2fb.1796215156.git.yadu.mg@oss.qualcomm.com>
prerequisite-patch-id: 0c65b3171a0b021e90c4e564867baeffe972de90
prerequisite-message-id: <c0abcd9333f66bc8a61126bf450f808e69354fb3.1796214124.git.yadu.mg@oss.qualcomm.com>
prerequisite-patch-id: ea118dfd714c013bfc05ec8ac3ed6c3b81b71478
prerequisite-message-id: <cover.1796219194.git.yadu.mg@oss.qualcomm.com>
prerequisite-patch-id: 7399b1c51f0c1f6112ba6bc70eaf5b5dcebbcc6f
prerequisite-patch-id: c7a6a4d9c7508ae0d0b427c4005e4b9b51f2cb9f
prerequisite-message-id: <cover.1796215830.git.yadu.mg@oss.qualcomm.com>
prerequisite-patch-id: fba35dee2ae499084b22f7c016ef44994349fc58
prerequisite-patch-id: ff676b22a0a3298815597ca9f346652bdb8ecacd
prerequisite-message-id: <5eb53455418350f2f2a515ff39c95ab438eb2a05.1796213729.git.yadu.mg@oss.qualcomm.com>
prerequisite-patch-id: 13e83254e1811e9eace31602b8c0ccaef0088c8c
prerequisite-message-id: <07d2545b5bb6bc292ea394e1683ab3c5b757fe94.1796214626.git.yadu.mg@oss.qualcomm.com>
prerequisite-patch-id: 0ab3e46ac2932ee763320730032034428027eed2
prerequisite-message-id: <d41a6a0104cc10d450c23ab5790c009b940044fb.1796218513.git.yadu.mg@oss.qualcomm.com>
prerequisite-patch-id: 4c261e50158c6e0b5ed3e89b454a4a9a1ea26cc8
prerequisite-message-id: <2e02682435560e91d7e47ef5851054854e823249.1796217713.git.yadu.mg@oss.qualcomm.com>
prerequisite-patch-id: fc2c90909a879edb066a402f62fa5bdb655ee53d
prerequisite-message-id: <ad89d2a93fff098d7e87be7c8d978adf02538b86.1796216499.git.yadu.mg@oss.qualcomm.com>
prerequisite-patch-id: bf8dc5bfd5b1837dbcd3aec6d64a5473ec464db6
prerequisite-message-id: <6cb645210eab77f0e8e3a0132088d154f3f63e01.1796217152.git.yadu.mg@oss.qualcomm.com>
prerequisite-patch-id: cde74e8fdc581e53a79cb259d55a4319a8f38906

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

