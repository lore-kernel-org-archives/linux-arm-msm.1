Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796912582;
	b=4p7EU953y/gqZPyTx/wbNVL9QCgCTNQS5NHK+wpT8N03ATlhw5WMWg/fm8HymY1UQBbo
	 99V71hnjQ7XPWkrQwi7IKF8fd987hmFjwhEvkB+oohMbJyEVPSzmrAHwRfInMc+zaDrRc
	 vgrtVKUKTtROJBRmgoZu3pOKUx4lJDjEz9my17QnDqsobHWjYFcJ69vmnXguzILp5X5j3
	 +i4ncUa5/27riJLia9pcb0o38ax2vxnKPs1ffrra43+4CJobyolc4hlhWXJy+pq+Ecxhn
	 USXTcQ7eU/aeJocLy/lmb1MSzAoEpDundNX5WiULYK25gUr2sf+Cc1XU5hPUEak5nbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796912582;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:In-Reply-To:References:Date:Message-ID:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=O6dSX68/QXH5YHTN9zoKUQx7v4anr0+l/Gp4nA1sT4E=;
	b=qzAUUo/RBkhEFcCy7EG7QQXY+oR6/wmVpCYTyUnBn2oxWs2sHvYCBuVG0dDtl4SVP2Av
	 HPOe5WoPce/v5hNudkR95dSAHWuwBaf8r4xRWI8CzIKYZdml40j0oxUR4fy2c/5FDe8Sy
	 Wsz85r7M/IFUR2P3fMQ/Z30+V1r3BUbN8xGCFNQOBcsS21UZvg4dqioGxuqkRPnobIR/2
	 pKz3sJngg8O9MN/gFIB1lghJXaTDvWFYsYGYTO/XuBufoDGRMe4/wKMQSYKbEJJaoGN/t
	 G2VCh656NPQ6qzd2RdmlKWMDodfwdKQjRaC1ltNgqK65C6w8s+PV5bUKosqZdVYp8hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MTGdztvM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X7lGz8ut;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DEA0606A327
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 14:23:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DEA0606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MTGdztvM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X7lGz8ut
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAAJIYs2667644
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 14:23:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	O6dSX68/QXH5YHTN9zoKUQx7v4anr0+l/Gp4nA1sT4E=; b=MTGdztvMPbMaHuPD
	8vNWtC62LmvSVTbf1tnCVx0it3UM2BWGZuGhxQLSTz67sm4KbonqK9xeWOlF2wVz
	rMWOcH3mCZMJVXeWOIRfZIxKUeWKsVgqaT9c9VUAz2tA4W+MK9mANtmipNePTQ6b
	+ZTyAjOwxawyivQ5lUmVE6uFFisPc4ml44b6w6+1/9buOfRiCNNzOFnoIg7SsBWX
	F1clo9Ei3sTPVq/f3aHjeSpAGwqHCg4WyCxUIVG1VhfdERtPYIPloEfVdh03Y0ok
	ZcLuF/vlP3147cFE/D/+i5qqQWmMhVAXgOtHhoANtXrGNFsjlnkgeN32ZMMG+404
	3n2g1w==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com [209.85.128.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jft7s0uu3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 14:23:00 +0000 (GMT)
Received: by mail-yw1-f200.google.com with SMTP id 00721157ae682-8b4d1e90b9eso15942347b3.3
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 06:22:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796912579; x=1797517379; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O6dSX68/QXH5YHTN9zoKUQx7v4anr0+l/Gp4nA1sT4E=;
        b=X7lGz8ut4j4YDiVG7wqG5jyg+PLXk9C/r6qmU4LogbKLn65NV5D5AMPoAkcvCScsvQ
         ioHArmIT1sHM+RNssPiCM8okutNSC4rbNE1bdR62IEvGxdJciZoiOIe9/XZKJPdt19v3
         8DZZsVCa4LKwyvFQbZ16j+UHozR2mcrxzKRKGN8WSU+nsGsR81gozsoUBHXi+fBxbTjW
         2D/aF4o9ZPZONKq/p1wmBKNeIjfCB8yukUSsOUnMZw47DZWqB7VIMgBkeEBIggMryiR+
         l2FpPL/IOx+Vv6bM3XL//H6z2GPr3yXfMF+TdZTuRyMAyAeWyecsVa3QL6cjmcr1f2hM
         Ynzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796912579; x=1797517379;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O6dSX68/QXH5YHTN9zoKUQx7v4anr0+l/Gp4nA1sT4E=;
        b=09P764E48ExoQd4QlvyEe31qt/Ya4OXLRfDN+cszcc/6b4XXGiag7n0P1kKO5rRIAv
         PKyOgbM5tMAVrQiyc8HBxkhn9vb4Urj+ij+7BV7HF6PippXNYidzcrZSe1dqrHXDVMi/
         Q6FCdiq1Y7SGiYR2maltuxSS/H1jNuVxJOk7vnim9aW29z8lLp8qaB/FpagfoZrnwIv0
         DYwM/9opn2FcJw/dJR34PuNFqK8FrLD5voBYJtBOBwMnJp7zhvzTKR/a4n0d8YIvgdKT
         A1RawV1KZs1hX9NHfX0se9TsO1mk+VcB1R1EaL8vRSo0p67Sq4MbASdT6vwlSNehxuvk
         6BMw==
X-Forwarded-Encrypted: i=1; AL+hErHZVEmUIcKVqpQX8O+dmUnd2Cd9JTamhaIu9V/a10gnQVGgx/UAkjRWpPBFwpEauF6/IX75oOMSx/QSUZuP@vger.kernel.org
X-Gm-Message-State: APuU4Z/oo7ltGrQQj9DO3hP6Oz/fZRRre7CJ1hTGSfXY3hTl8nvNKbki
	feVhekEl2R3LpFmxH4m1i45EZDKCxViESAh/2wNzcQT8JnIW2vTPk8eveEtq3/397SeqHXSBj3M
	re7dg07fg8UIerxrg89MONqlLLBnBlbDDn3EIN6y5EZQUKsg/OKVVYwx/asDHd1PJPQZ1
X-Gm-Gg: AZFdTZfYGOHE7if5GfhNST1Kk3/hHGvhq03E6bN/d4jIjGHvHFm989b1vIjVbO209HB
	v2+THe62F/WqagaWiFNeQ+oxGUZp+zi9kcsiOUvPe2YQwjXXSQBoQzX4VJrMZVmxUdGtL/Gj9N5
	4kuPYTOiAA0+OYMJK6uwAsMBs1MVe12l77HcbG5ZN/CR8plX50T0mLDvC9jwzjcCactZ5RZk3cp
	uUvtjsWcme2RUTMFYuCndV9e8NmH1miluH1fHAa222BtSwfELraXiG/70VSDNvLy5pgXIrCiMo8
	jlK88eahImVn50h7zk2GlFvNmhlcGJQlP4a7g3o/yPr8CIVCmK+NuQIKEU5NVg2MHOEABsw+hBx
	VfLdrftSAi7miFmlgWEvFbJj7lfQ1LX8aehTzvPEvD3YsX4uXKVXK1PSWF5/YtaPhmGX+GASgMd
	RN8I3UytLqPe0x9X5c9XSbA54lSig6/z2+5tSfILjQcU80
X-Received: by 2002:a05:690c:8:b0:8b4:deb1:4b0d with SMTP id 00721157ae682-8b735884bc9mr36851807b3.8.1796912579015;
        Thu, 10 Dec 2026 06:22:59 -0800 (PST)
X-Received: by 2002:a05:690c:8:b0:8b4:deb1:4b0d with SMTP id 00721157ae682-8b735884bc9mr36851677b3.8.1796912578457;
        Thu, 10 Dec 2026 06:22:58 -0800 (PST)
Received: from x2e.localdomain (108-208-224-205.lightspeed.gnbonc.sbcglobal.net. [108.208.224.205])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7366cc74esm24539717b3.32.2026.12.10.06.22.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:22:57 -0800 (PST)
From: Tyler Baker <tyler.baker@oss.qualcomm.com>
To: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>
Cc: Bryan O'Donoghue <bod@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Suresh Vankadara <svankada@qti.qualcomm.com>,
        Vikram Sharma <vikram.sharma@oss.qualcomm.com>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v6 0/3] Add CAMSS support for Qualcomm Hawi and Maili
In-Reply-To: <20261203-hawi-camss-v6-0-6a30cc09a064@oss.qualcomm.com>
References: <20261203-hawi-camss-v6-0-6a30cc09a064@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 14:22:56 -0000
Message-ID: <179691257642.49414.10472956353806074420@oss.qualcomm.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1NyBTYWx0ZWRfX3iL6tinka+aG
 MQiLmAs32/lTlXbBHphCrWVOQdfL4MnBgemsBZf7g82f7dwngJ4LyQh8y2BVTg3EIBJ65DqBfHD
 fe1L4f90KixvMt1jHSXUGaItYfUZ06myxKpdY+yu2ky/AD3sDFy7GVwFDoAfNo8ybASbhD1aH20
 8ccvz9Hd63CnhOzeGlFvbzr1Lfr9UcHBGLtlJqXcQbgUN568KbSQsQVGK/dkcOapomVmIl/6/uf
 2fRnozXNCfhxSvmTHwXgV1uVmbObOSQyaze7ytR3Qykhjuae8hJn59pLs8uRSTOUaBsMKQVD80G
 k2d4w835kTTHJXhz7VIO7cxSFJRdSQ0wkCBki0dIp0lVkG4vW9Z2zxh/OnaXnU6Sn6cowHrAV4T
 DVMqRGREirxQZ0FGMCOCxAkdWws0CWT0JhmMwvqOSA2MS6PBeeqlfX0JDKA4N5w1VRfBeuehSkZ
 7UHscvyCt++UzNhEqIA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1NyBTYWx0ZWRfX0NzJprg5yOth
 +lm/T0xOPI5vGZGov+k2wX0Cc+olsOzqD4hWzgVRlgaW8sJehavnsmYKONmLn4A9D1y/BIVCX8k
 W4mDCUWQc/a1IuEytWRHqazjXl7PPFE=
X-Proofpoint-ORIG-GUID: dqop43A1VfgnzhHTjYXfF7i9bpVcI73L
X-Authority-Analysis: v=2.4 cv=FuaQbGrq c=1 sm=1 tr=0 ts=6b1ab5c4 cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=PFxtTy0squD/fJwW5Be2sw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=orrYEcdjCWz63NzwMQgA:9 a=QEXdDO2ut3YA:10
 a=kLokIza1BN8a-hAJ3hfR:22
X-Proofpoint-GUID: dqop43A1VfgnzhHTjYXfF7i9bpVcI73L
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 bulkscore=0 adultscore=0 lowpriorityscore=0
 priorityscore=1501 malwarescore=0 clxscore=1015 phishscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100057

On Thu, Dec 03, 2026 at 01:47:40PM +0530, Nihal Kumar Gupta wrote:
> Hawi and Maili are recently announced Qualcomm Snapdragon SoCs [1].
> This series adds Camera Subsystem (CAMSS) support for the Qualcomm
> Hawi and Maili SoC's.

Tested on the Maili MTP on next-20261202 with this series, the CSI-2
PHY/CCI v6 series and the Maili camcc and CAMSS nodes from September
updated to these bindings ("qcom,maili-camss" with the Hawi fallback).
CAMSS probes with 5 CSID, 5 VFE, 3 TPG and CSIPHY2, and TPG0 -> CSID0 ->
VFE0 RDI0 captures 1920x1080 SBGGR8 with the incrementing, alternating
and colour bar patterns as expected. The CSIPHY and sensor path, the
lite blocks and the CSID clock scaling were not exercised.

Is a respin of the Maili camcc and CAMSS DT planned on top of v6? The
September version no longer matches these bindings (top region, node
name, tpg and csiphy_rx names).

Tested-by: Tyler Baker <tyler.baker@oss.qualcomm.com> # Maili MTP (TPG)
