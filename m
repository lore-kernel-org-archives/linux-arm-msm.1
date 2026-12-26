Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798316458;
	b=uxIuAlfWYc/EJlZzOSs+8rtTK7o2Dw2IAHoTTJP1zpxWg/HoTS+38qev/rvEm72242Hh
	 0aTOR1M3qJ62q6kIy9bxZD/RwQ1tqlSgUJQ0yS4WqIDm3RGTPxfeusbAiwLvBY7QGdLYa
	 l7WQc+jVpQjdRXrqZ3YEkzFI50QXPw3WasbpDdz6CRfcYQZhzcrEgkRbogd7+t1SoWTWb
	 hYQfK/e4tBtYd4C+2+Osd7yQCF2irgXlb7q/QOyA1AJPGlEor8wbbEgrY4WVIGwPph7Zm
	 mkiwYpBsNGeZI4ZmUKIcQaF3QvRV7Vgbd4qEX1cR/EAErdDt8OhDQutMEdZ1Em9J9Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798316458;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=aL3/M/gHdx2b6OxBmoDZcWk6r8YP/c0ATf1H+TODljU=;
	b=VJamL3Cfy3kzAD+uiBANouX6w9eFTDX+7VBPMygPzVekjwFiaF6kmcl1Gqowu7qGE1jy
	 eLtUf7+KZkyDhkCdw29tiKRVbCWMVDmUZOErZtvkToQjjWTI3bf8jvi1S4aw0jzI7uhEK
	 S2X9gPy/FjT4jlQkojdtolJ+q4qQB7WLnNJehhOplPH3vDHGPCs+dAG00qviJIJ8uHrW3
	 gIrwC2HT3P72gT06FiUiHcxyRxGsybEvH06qu1EJAeTEtPVHCZTU5HoZ5r4lszCgWZWYz
	 Rm7LhtXYcI37Cwj3IbDM3iqPFheoSgzydqL9lmrt+3m22AGhIebTVutivkhrOOMzSgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e7ioRmVl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GxKWtc8H;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A051606A31A
	for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 20:20:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A051606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e7ioRmVl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GxKWtc8H
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BQGuEi5847297
	for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 20:20:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=aL3/M/gHdx2b6OxBmoDZcW
	k6r8YP/c0ATf1H+TODljU=; b=e7ioRmVlmnMuA14gAX6qxL3GSOsb+lq0UVN3OM
	yLrl1vWxvEV/euajKCdsDW7sYOgnJJyx+qr4uaQqvBFw+DljfzjLJYavTyhzq4Mx
	Pbh9/gna96x34/ZKd4C6+7d3W14qkQCWPk9KFFFAZ27gJd1qfsGHIthIcgfc9Awh
	Sw0KxEVrawi2mtJkm012grh0sVTP45sLvArP63OVPb/qi5KfDlzuatwCmitS1xDm
	5HebD1ay6TOjN5ySQLWcZj2aBOAGUOqPG1clphVUfA9BMGIXdLG/DKHj02QFI0T+
	KmA+f0SZcUSrBki1N0os/re8FbHXV8CnZk5/AyWJBLZrqLdQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt6v9s64m-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 20:20:57 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-95302c86b9aso772890885a.1
        for <linux-arm-msm@vger.kernel.org>; Sat, 26 Dec 2026 12:20:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798316456; x=1798921256; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=aL3/M/gHdx2b6OxBmoDZcWk6r8YP/c0ATf1H+TODljU=;
        b=GxKWtc8Hdo+jwSrqgqZkCJ0RBWD+nsL62NbhBkaiVYsso+GX6L7NcBvHcvxQ/y8ITv
         4EjhD3XHR5uYLsrl91zdfm94FMZoNH24BYm3r+2i4pZfGNmSRKEnK+sLEUtCKizqHuT8
         mu4A2KsHC4ig+Ph1V+cDvvmeJATV5JLMtdD1sNw+5rEb2G8k6/SrE9LHEw+kUf5L846P
         /xb+Az9WVdubOc2ZlcrPOjGQUI1/mRjpKM44yK9YXk0hSX8khhbg4ZWxq45oVllfLuZe
         3ZJaA06tGJd0fhihf3EE+dHead4Gj0qtmQbP+QgAL+cnwdb+Lyom7xrJblfQNe+3BGR4
         RsbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798316456; x=1798921256;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=aL3/M/gHdx2b6OxBmoDZcWk6r8YP/c0ATf1H+TODljU=;
        b=L4HT9d9WgnJLjyftOmtdbURU2X4QT5AWtBv3s2JEAf31Qbe0iVAxzLyFH+Xw6+5JiY
         eLibzyP1Se/m/e+lxt2Hc6K3bB8cr1birjm/VgRlLW2yK2oyOQfJbX5ES4lhW0GcLrxm
         S5KrjiY/GQcqtua0HPl8FhtH27abjuoSYtsX5suzR6RiAhf908M6tySxpuDBLZELGluj
         HR9x7OgzYtG0Bl/5ilQe0ovSuVxrXoi5mEle8tStA/ZSYbzkpnfjnKzQ+ZhykDF6essV
         vFas8IE9FU6QWYB6HV+PcV7PgdMKdo0DDr2Y1bAhJ92OVSIfUJKlwDYG+lduvQYKdJe9
         b+pQ==
X-Forwarded-Encrypted: i=1; AL+hErF/VbV5ij2pSuyCfCuSl+YQ290Mb5XeHq154LCNuruPSLJ6Ls2WLFz5vUHy+uLVZ6XalVfoL7znCPZU71KT@vger.kernel.org
X-Gm-Message-State: AB4q+uFqvEkvAECeMm2l2AqDHzrb7dtTQ46DEkXWi8DzV2KpTZ+3XF5I
	yVn+HvWJStqytD6voRUC7/+LnsJquEQcJ4DXPnn330hK+hYJsO7b1RPNZO0/QViGijy5bMnN0s7
	D/lMXeQoau8+3Th7lZsguUtf+7GbDjMRojKjyhVywI1PrFXJjHnsN6DQx4LDQsS3CWm0/
X-Gm-Gg: AZFdTZey5ENO4TOCJBoPGH0QVfgGRA4sO78vpDFzuio5xM/oJBNmdAInBWtGQh4U2ao
	LVl9VD8lD8XPQPH4pGxEULYQRDlua27/HIlA7e/q5d4FTsnwPSiVfP2j4A89n/HDo7JOLdJFIbf
	IwnxIwx5Xv7a2HveQpnp/LFppsQgZhJgeJEpVgtguE9FMAFyh8TX9cRgoXcPsbXZBPmHIg680Zq
	IfKqeBdcXyaX8an1xpowJ2v4nhjUpJqLHN1mDtXDEN8vJXXvlZlyX/3p0cbmvVzMqWGHF4WdRHW
	jd7ziR4agubjHjz3/N2N0i3xxXGJH4srPC+1thJgtX4s5HH31bYY47ZXMxPSVG3jn/d5PspgABc
	1zuaMkHQO+SQwCecORVsBzQfcZ/3pOeTL3Did+YhhkyZoaZyuBy7TeLXWLQWapVg3AD66jYcwO9
	V1BXoONxm6rDnxjPIOEtl9fcb+5ibYttlrP1VrB871mSeLpuQ+6Qbonih7GaStCZHIhx8ZCDLZ
X-Received: by 2002:a05:620a:3915:b0:947:7f5e:2b64 with SMTP id af79cd13be357-9562b366658mr2851099385a.18.1798316456188;
        Sat, 26 Dec 2026 12:20:56 -0800 (PST)
X-Received: by 2002:a05:620a:3915:b0:947:7f5e:2b64 with SMTP id af79cd13be357-9562b366658mr2851097285a.18.1798316455766;
        Sat, 26 Dec 2026 12:20:55 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea270e8sm4287792e87.82.2026.12.26.12.20.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 12:20:53 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH 0/2] arm64: dts: qcom: sdm660: enable the CDSP only with
 its firmware
Date: Sat, 26 Dec 2026 22:20:49 +0200
Message-Id: <20261226-sdm660-cdsp-v1-0-c3d66a1e2ee6@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAKEhMGsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIyMT3eKUXDMzA93klOIC3VRDY7Mkk7QkE3MTIyWgjoKi1LTMCrBp0bE
 QfnFpUlZqcgnICKXaWgA0IrL6bwAAAA==
X-Change-ID: 20261224-sdm660-cdsp-e136b4fb4742
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Nickolay Goppen <setotau@mainlining.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=703;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=8pY5Y5hQyxNCZOlvlC5xedzItch1jQM9XOysM8Fn2GQ=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrMCGiJvbJtk2WUfTVz/QgCJYXVpwft5C6VSu+5
 x73BQLD+oyJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazAhogAKCRCLPIo+Aiko
 1Wq0CACxCE0REuYHRbvsCG+fP3qltF0C6IwiMMxo8t65KmpkSrr8BclZmDMS7MN5lsQQbUbjmZc
 dxNvB9QJd1QqCs3iF5LD3Km2grQlgMBfYAqRXo+TbMbDJxVZs0tzzlr1U6ofr6V7Gjaqs+/9qOJ
 s4/njrhFH5mk5i87kbTrSgvh8UC0BzrdnSl8hu6PkPoiSRwmpqlSRnw0dfu08nglqCijxIdFv0m
 +BFBOFWr9jJBxA/9gC7F4Ldvt8vHcwxoC9xdBqWaTvPJF21xyR8Hm42/y0R/KsAKnBsXVI2qXJ5
 9oYYJWqwIY5sYxwkPJoZBc1Sre5dXMU5fCKgTYmsB+3F/Lkw
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=BKgmP1QG c=1 sm=1 tr=0 ts=6b3021a9 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=VNFOn4YI2lr-IsDVeaQA:9
 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: BDeY5XNcU_yYFcJT1UUuJwJAsCvew3Dz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI2MDA4MSBTYWx0ZWRfXzMObTewnl5Zb
 xbi3J1ZlvFdZCCph+I4HUxKfsztHwKZuRfjVyXIU13YkJzHhXSlsMzL+PFswp61WAp9RL4tmluD
 tIeJiUFOHRRQcRI0EjSJhE/HitI91q9NtYzwI42SwJmkr+Ch0cztqYtfBHBP5Qd0n20/16BkT1f
 Fxk5GbdZN/MgM/FsayGJuExDy589C/iqfPv7bKm8Wm2O86uLyAQNxHVovvWCfqn03gXi+Q0zPWP
 b9vN/2Ll3iYU6LQRzk/WA9aDFsFHEkSXY7uSL2mHcrHe+8/B8oHmLEAzV9xKVTQTxr+8/w2Rs6r
 XGnPFhbXKmVJl7vYK89B3nHuLOkQHuO8try/+vyjWce8j8toEyDxOKtvm/U52bjZS7FqK1kkUzr
 rK1bIrqGjSspavVebDBVEBU34VJA6gSoN8tGb4vzMVEIyqUEMEpmqQ540TkQhz2xwUiwX417Ngo
 aP77MKft5NCtCLcr1Cw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI2MDA4MSBTYWx0ZWRfX7i+qqPzV33/S
 YB4A8P5JK1wwLFTZcTUsVsnaUJEJ/V/pKc48y57VSnOWc3GCGrNd0+CrWoj4G7W8/H/H0IHk2LJ
 uCGmH9AseY71/pJX6YWnZVzFx1Fdo5k=
X-Proofpoint-GUID: BDeY5XNcU_yYFcJT1UUuJwJAsCvew3Dz
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-26_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 lowpriorityscore=0 impostorscore=0 suspectscore=0
 clxscore=1015 malwarescore=0 bulkscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612260081

The CDSP of SDM660 is enabled for every board without a firmware name,
so the kernel requests cdsp.mdt instead of the signed firmware of the
board. Disable it by default and enable it on the Inforce IFC6560 with
its firmware.

---
Dmitry Baryshkov (2):
      arm64: dts: qcom: sdm660: disable the CDSP by default
      arm64: dts: qcom: sda660-inforce-ifc6560: enable the CDSP

 arch/arm64/boot/dts/qcom/sda660-inforce-ifc6560.dts | 5 +++++
 arch/arm64/boot/dts/qcom/sdm660.dtsi                | 2 ++
 2 files changed, 7 insertions(+)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261224-sdm660-cdsp-e136b4fb4742

Best regards,
--  
With best wishes
Dmitry

