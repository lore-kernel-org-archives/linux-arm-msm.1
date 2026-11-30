Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796052888;
	b=N9v0kJ1B0EyHLLyZ/ErWXa8+XUWGO8L5pQrBwMwydRRh1EDAXOuzSU2xJDFeNlLl2Klq
	 IVamjyoZKalGROmtF1Rcn/kPcOIujKRPN8e7Cq+f5cZdgJKYcUx6Zwj97LrXYlmrD0W7D
	 dKgyT2Q3AuyaTUI6hcDXBdzwp4Y0a49SihG28/te/7SEG1VP8hWa/i96txaerS8JAqKJj
	 N3fU+wZICeJBorZS+7nXyR0t4p+ybaYGgS9Zk3B4Iz6QJOVm8NLw89XM8e0eUIJrQwy+m
	 RaP9n/PQmq7VPJVK4oBgUL6qrdvDWVpLBSaWkBcnt4cksbQZUVhXpy3Mk+SOwZbt2rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796052888;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=nBcnNezVKWEmKn82npz5O37tTxFJJSRBYtzt0ppbV10=;
	b=PlPWAOxqE2btrAkALrOIM7dFzmSApdV2VnsPYnssN2PhwVYjJLbxtVM1//fk5sNpMvYE
	 zgTZdyCgV1CVZLrX9ajXMrMqxlCumjPsBvELHX6sMy47bHwfP1gzuxUuNXMpRgi4rmNPX
	 XD1AWlKwAUNwnVrZzUc+4cBUWGcmBT/lkBuoVJYwdiPgSAMGUcpe2Ytaa/kWOiqB4Hfhd
	 A5GQbJJmpNkfMFoPVv3dotNEOr5gxKutRCXD86SFf5mVT3GpYSlzMUGDUajlsSiNmiJD/
	 EQI151QJXs7Uq7XU9vrAYzLLzYa0pPix6JhtP3cE4sqDgLdcR2PiIP4Qby4QWcBbS4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=a9i6JgyV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T7sOj6f5;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88C6F606A327
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 15:34:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88C6F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=a9i6JgyV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=T7sOj6f5
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AUD8GeX849072
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 15:34:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	nBcnNezVKWEmKn82npz5O37tTxFJJSRBYtzt0ppbV10=; b=a9i6JgyVjX+/DCo2
	D0I4VtyB5TnEMrRLi2GuM7+PQw0gcDzeaOdRRYpvaoKAo+96kREVEaZALQBZIDRj
	EZaf/NkQnMKKitMEs00I20ySOKMtuMUQ7CiI/poqPViS4Zeel623S31xIgWFL0Iw
	MciI7QnMO3or1Mf66qM9O76awDf06qqHn8qPxAQZg4oSgkBNasIN7yj/dF8bSEFJ
	92d8q/d3dmTm4JEsHNNiCADdhJkITD0ItgpEwo0q4v7VbishPFOCHtTWJJKM7d4H
	VU2Xd1nXOo+gaUGvGNyclkBb3yqrsiVTESR8xwWpXz5xN3JtUHXAlsZrixmUkBTK
	Vf1ElQ==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j90c1tvdq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 15:34:46 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-3869865a304so10996644eec.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 07:34:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796052885; x=1796657685; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nBcnNezVKWEmKn82npz5O37tTxFJJSRBYtzt0ppbV10=;
        b=T7sOj6f5FsgaijUbAtnXBcn06m2JXACf8rLFECDrnXdPU+VJiozs8fAvq/ClH69QjY
         tWAC03HYcRKO9fpDb6KZwVv7ysAZ7HyWa3up7KOMSRiSfRBlnnNQA1CToTMxxD3+qXu/
         5kt0ftE7wNOXYWUcSQfw8b1GyLJRknrWoOUqCXTEyOZz5sokbP70RAgyJ8ZC9wOYiH70
         q5IDo68l7xpGafyKdQZ2lHGFWvJGB4ONE8slsl8hoa6i2slx6u5LzRlXPrG2urJcU/a6
         jUtkng4Twk5kAoB7f8X5vhz2jEKgubbZNe5pJI2wZkNCogy0XsGpsdXZi/4sDJ11TOMT
         E53A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796052885; x=1796657685;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nBcnNezVKWEmKn82npz5O37tTxFJJSRBYtzt0ppbV10=;
        b=jFizT6jopda8vie83kxrk4sMlUHPf8aKifwpxhXfZNzAS2x7kZO8vfXQW8Wggdli3e
         2L+Sfo798k3/h9KcTvIAZqcLe7frMAddnVe3iN0m6G9ocFV2QHZudbfuS7ssRjHUMaNX
         8eeqKKHCgzkBVsuVwMWbngqyJiK8Qd67k4J1RN1aw6ilFmNcPQvzZ9hodfMqyLeRF3QU
         eaFKO0HoQTTv6OUnc8QDh1F7857ui7ApsD4TVOalRM1qC75t9FOBjZgOxRwJQYTPOrpj
         Ln75nbE/ShfM6j4BV+Yzj0M23EOItYAaLhm8H7MOEKjsc4Grgzg6N6T7+kFnunnv3qOS
         WHNw==
X-Forwarded-Encrypted: i=1; AL+hErHV8wCGQgBUrxnw/aZjUHojBNM/4B3U143qv+2ZRP0vU0miTq8/j6W8P27XCTVGxjBMmatBix7d6T4YHRZH@vger.kernel.org
X-Gm-Message-State: APuU4Z9BD7/9L8aU26w0e/qMuEDdEQen/6obL9zkrXvZxuSrQet4hvWi
	5TpBAQOCEeqj7gdzYm/EyFLgbJ+toZ+jvzeeDWLq8PhBxP02EU5iJr+pCZvQT0soQbwryKpSp7O
	eL1q/8/ez+0r9mj9JsJv4Zdr7cRreMjj9/Wk3ljTyv9HTwFDhLb4KCSQVQj+AklQVlDlt
X-Gm-Gg: AZFdTZfK4RCpUNumEqUWiosDQgMvlUUURguhlWY/4woXbQG7yK62TyvinTwlmbsvMix
	xH/WiXbnKXIcks/P8ebPZuelilXPKyl/Cf8BdZ+kttEpkZYZLhI8IkQbbAeUeGR+8ejE0LeUXLw
	4oRM24XRx3uXQuUEFh2jM1OmKDG8PxN/iyL78eNc4rKl0U+GOukWdLFenN4tP2PkJ3I3sp0mjuS
	OQU9CptWsvRXyVK9wYTgrYeVE9RWpyjfiUoT+tNn+8Rt/oHUsCAR98/UCtjWVdCcwXBuhv58ZZh
	Rzi1PtqfpSlaLP0hMHgggZ5DXhgaqFyj2KxatepNpewBMEkIHPKY6V8wUPTci5Qb3C+hkyZGdsR
	TKzOddqoSheXcBlwhXjKzIGjKaYXUp5a3M8pZtNySwLc6WK+Sp03CoaawETmC8rmlxm8=
X-Received: by 2002:a05:693c:880f:20b0:386:a520:1029 with SMTP id 5a478bee46e88-386a5201077mr26815575eec.9.1796052885140;
        Mon, 30 Nov 2026 07:34:45 -0800 (PST)
X-Received: by 2002:a05:693c:880f:20b0:386:a520:1029 with SMTP id 5a478bee46e88-386a5201077mr26815542eec.9.1796052884415;
        Mon, 30 Nov 2026 07:34:44 -0800 (PST)
Received: from localhost ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386f676c3ccsm25240285eec.12.2026.11.30.07.34.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 07:34:44 -0800 (PST)
From: Sarath Ganapathiraju <sarath.ganapathiraju@oss.qualcomm.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: andersson@kernel.org, abelvesa@kernel.org, sboyd@kernel.org,
        bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, robh@kernel.org,
        krzk+dt@kernel.org, conor+dt@kernel.org,
        srinivas.kandagatla@oss.qualcomm.com, linux-arm-msm@vger.kernel.org,
        linux-clk@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, prasad.kumpatla@oss.qualcomm.com
Subject: Re: [PATCH v14 1/2] dt-bindings: clock: qcom: Add LPASS VA CSR HeartBeat pulse clock
Date: Mon, 30 Nov 2026 21:04:40 +0530
Message-Id: <20261130153441.3162255-1-sarath.ganapathiraju@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <b4c4f8a4-99f2-42c1-b844-3fa7ae19e16b@kernel.org>
References: <20261120-master-v14-0-112cfd63438d@oss.qualcomm.com> <20261120-master-v14-1-112cfd63438d@oss.qualcomm.com> <b4c4f8a4-99f2-42c1-b844-3fa7ae19e16b@kernel.org>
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
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=R7+WitRX c=1 sm=1 tr=0 ts=6b0d9796 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=Ap6vfRVnvtqi_6b7jWsA:9 a=QEXdDO2ut3YA:10 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-ORIG-GUID: 9oSEO_rL2Xr-4-vMvtwsewrXobJq0x0b
X-Proofpoint-GUID: 9oSEO_rL2Xr-4-vMvtwsewrXobJq0x0b
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2MSBTYWx0ZWRfX3TwRH2aoUANw
 /xetaO9qAFDmUHxBA+kBeAlMj8o1zKgc5FmhAcAO/cld3Z6cxNc0DrgWsZdz4Tw6WspMVJ+mWV3
 ZzHRYgSMPVZ35tlg6NGbk8+gL3ayPFTAmkEExFBb2lie2sXVUaNFM4JgGyNX2DlwZhK4Khnw2wK
 G1qWG10dOik5PFSpCUxKoXZX7O8DqENgZ3OH3NOgN5pEXMrSq3Bmk7PhRwvAZmfrpFhjB88xUNB
 fT9PjPGXYYVMo5MchGK9/rD8jk/eUKFxFEUDS3Ge908UapzMa5z0/OwvGGj5gyjN7mHSUO25Ks6
 v8ky809MUqn1u8mM8y41UdmMoDf0+GSHIQB54Pdgt0dRvEXZ0ACVeyy5BFSA0OjjSjvS+nlqHUa
 +4jDFKV+FKI5FTeMENAzNQnzm8t6BvNv2+NL83dxdEYxzrSLpiqBfmm+6PoVCg4SxLDgieIT0jm
 keRcUBJvprnork+p7LQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2MSBTYWx0ZWRfXyCsExP8IR8xU
 A+LIoRfhZt7l/0aOel9c0Xxqa7DjX/uDrYbAynXWRXYBQ/9BPez1WcJBm0g4NQsXdvfBurwI695
 b+Xg7P78piY7A5O7K6FnVosLC2KpJWg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 malwarescore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 impostorscore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300061

On Fri, Nov 20, 2026 at 09:57:41AM +0100, Krzysztof Kozlowski wrote:
> Drop, did not happen. What is the problem in responding with testing to
> appropriate email, instead of to cover letter?

Agreed, I should not have applied cover-letter tags to the individual
patches. I will drop Prasad's Reviewed-by and Tested-by tags from the
next revision unless they are provided on the corresponding patch mail.

Thanks,
Sarath
