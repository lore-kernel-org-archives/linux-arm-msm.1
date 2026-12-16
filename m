Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420321;
	b=Tj7vMOPnIMi9fV/wmZx/W8zEiJJxwPXhlLqko6jOZTPEXNSGu/kR3+2zn8jQTaHm7+qB
	 bI7IqR6ikDaTcp7kmDVWallCJl5SNaQCmzoRyzYNtFBOR+BUk7mAg27XwOzFU6y64EsE5
	 WUaoU3xYip0gE7+9dASTfAtGHFHcILAaNZZMTKajx3yyer8h8MHObP1OXi454dV9NKawG
	 nbUPT8MRUb1bAfJeU2rKydrXKkE22d3ZgbqOn7j464xWbo2acipxcVmoTJYTxYHvObch1
	 sGCXQzQ1LuUPDYLlTULqnIWtpK19GfalBVT68gtjvrQ6PEqKu9pJM7Au3Fbljj/jo9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420321;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7dLgcYri+FiodVr6ewOTW+iNyufiOYwf4DQIFPcUFoQ=;
	b=C2aI69V5KozRodCj2ejTq2RLDSsSqlMRGdFsxsx3mw0TYNyHQ11iT0X40Ez1mA5d9Nys
	 dMV+bmB0YNw6HpK05g5s4dFf2Ypxai/6wbShbHKTZF43mzqJXRLy/LF6mvOrsn6iVTb5t
	 P6HAROoJNz3EuzbLxpk67Rhx3VLVTKi+d8TNh3i/N02BTs/77Vy1gXXh0Cw0Erd7n0y0K
	 gReliAvYMo8IbI8RbeErPrehOMOt17OASl2vWX7T8bmMpJuVgNc094fKxjyUlMveiTXkZ
	 XGS6KM72LkvCQu1Ll0Lr6XhUbTiCmNsu6MNIkTCN9vfhf37Uecxb+3fb7jC4H1gjeCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=p8heDSMH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Df29x2fK;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B65A1606A31D
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 11:25:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B65A1606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=p8heDSMH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Df29x2fK
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8a1Ah2965194
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 11:25:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7dLgcYri+FiodVr6ewOTW+iNyufiOYwf4DQIFPcUFoQ=; b=p8heDSMHBiK+QbI7
	i8StOXGzS3k86jqsDUBSNe9CsT3dWsMrd+8K/5A1blgXEPThBIx0g46utuxhCP0N
	spbQEd/fzFG3TV0x96jd8UgBo6r2LedPWqFFlXIqsKgwu/4PNVeprffiZyiKKTCN
	NfL874eWq43N/mX7/8GOUEnDZwCmiV7zYIvSAj6Cc01qyAKvjiDu2VgPs1RMTg/9
	7sliaw9rObXFTx5NbuAJwiTOke7Nornf+n6OQZsM735ACcc47KojTWWKTKgXLZMt
	rw+bLP+EI3WZ7MMX1k5MwaE85HtiAyhWTp3v+K2SerhJI1poYFzNIcXgTpZ1cFnG
	oK/LLw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkq9a8u5g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 11:25:19 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55eafd730b4so3413981cf.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 16 Dec 2026 03:25:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797420319; x=1798025119; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7dLgcYri+FiodVr6ewOTW+iNyufiOYwf4DQIFPcUFoQ=;
        b=Df29x2fKtoa34XSc40NloYk5wqHLEZxEDPDCPi/551wh8mY1LWogEHErSvnSCcnwj5
         CstJhxzld4UT/SkhxkrvMTD0a/OgnDBPgIIV3x4APysy+f1ZGLzBzEs++gFk56EqPSvA
         VwDTaspkM1oJWAMiIEMfw9QpwmKIL5u6NExvil6SoJ3KN7bLtepMXjqA8azrw0CYppID
         06wK+xbzu6d69+NN72ka1LlfKolY8mDaky/2ar97DpwRw/vx+NMgBcN3Jp9aggxcaL2a
         bG8PBb3dpchBexbnyC8vqm29aVhc/3igaX9ljW16Ip/ebEg1TFzW8JFlEOGIeX4kK0oU
         YLeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797420319; x=1798025119;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7dLgcYri+FiodVr6ewOTW+iNyufiOYwf4DQIFPcUFoQ=;
        b=u6wlV5+y5FA2tKhuD3HoZb7y5PB0gpMORZa+Fr1ANk+Je4GAeXP8mkP9JQQ27BfhG3
         fTkCO53ICEICcW72l2YEfB3yJ2fFbjOOPSkqp+t08onUQV3Pq+5PMsHD+P1H/tUb9R3o
         pKj21UJlRRaJcG9xw9Hk6/APTzNboFIvRyZHEyC0Ndc01M6D7hD1yl+J/nM712SlcfWT
         s6xSjZNETtzMUMOjLgK7rqWV1K9tFTIRNuimLdxavy9ZaL/AheOLboEvTYUWk+MzspRv
         WC13OsIevt1JgTjqYvoBX7+mD3rbU7T9+cmzoI84bnA+bUbKu0MEIzbQgxYxSpWYYz5u
         TmFg==
X-Forwarded-Encrypted: i=1; AL+hErHZhKll7XxZhP6an2E6PZBkTkJhbgvY9RMs2QqWzqDxCWIIUmnkI36I3IVx6u8+3MkYR2fEG2b7rdsdMzy6@vger.kernel.org
X-Gm-Message-State: AB4q+uH1liq80L+yMiZWc0FxWjjTimCy6aVY6Fch+zkvpWRHDSQYqyxi
	RBhrcWM9X3U3EHyFrfON4Yeds+r7TKl1cvLeXPc+hC2j5fXK9srxNVPlMS2eqfepzHemKG5L5QC
	eU+W7+VwzdpyR2ZH4b2GgU2bRorDEJNB3yBXP8oVRjb9sFEG8HmmJx53sSmu7nnxUtVbc
X-Gm-Gg: AZFdTZfHMfNWKpgG9ckhh/Hw6bHgvjTXwt1oy2fFsm4DOLIIWMLtZgN8wBXRS5MaxR8
	/niWV5573StEIBi04ZrUsvVx7aSVWtiORJLH4XcaCr5YBji0SbEXT8xQR0dHy1KIjlHaW3imwXL
	8Ufa1LP3XO0FSjSYJep9SZ1555yyaJ96T2Blj92CDN4opCXJXPjym/8JSvUQNgekL3iGHdV7Rft
	6SFwD7jet8sVQxzYesgvCS10X9PH3VHXOTpz6qEeoO7GDEOKceMj00i3uHUm+hXydgW5QqkXhlT
	DFDrWXdodiYx+y7bSmfXRzxUuWjp7hc59sRhDFm14xghcbp5dAcRjcpXer/rEzkNaO5Zbc9I3o7
	uzNVdSiBGcgVrVb9A1XKwh1NQ6hPymztbdv6BWDNP5JR9R9RJy+JqtEe+LSjzCkiTGUOROql4Km
	sllKWmTg==
X-Received: by 2002:a05:622a:5c1a:b0:560:370d:1426 with SMTP id d75a77b69052e-5603dd99193mr58088381cf.3.1797420318906;
        Wed, 16 Dec 2026 03:25:18 -0800 (PST)
X-Received: by 2002:a05:622a:5c1a:b0:560:370d:1426 with SMTP id d75a77b69052e-5603dd99193mr58087801cf.3.1797420318321;
        Wed, 16 Dec 2026 03:25:18 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670e8fe4dsm69984366b.15.2026.12.16.03.25.16
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:25:17 -0800 (PST)
Message-ID: <c0cc38ad-6a9b-4b20-a080-670cfd0fbad2@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 12:25:15 +0100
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
Subject: Re: [PATCH v3 2/2] arm64: dts: qcom: Add Motorola Moto G5S (montana)
To: devopenm@proton.me, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261214-b4-montana-dts-v3-0-865f84ac41c8@proton.me>
 <20261214-b4-montana-dts-v3-2-865f84ac41c8@proton.me>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261214-b4-montana-dts-v3-2-865f84ac41c8@proton.me>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=CIi/zhrD c=1 sm=1 tr=0 ts=6b22751f cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=nHrAb997VxyaAXb-gVgA:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: yHep_x3Sg7bcUVygTaUvJZgcWcR74TFB
X-Proofpoint-GUID: yHep_x3Sg7bcUVygTaUvJZgcWcR74TFB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NSBTYWx0ZWRfXyt/XfFjuDl3D
 GftwIdB5ONDrew5Ujo0/8FopUWTMLpHA6yRGKuidmVsq1H2YA1THGke0O4blRrGpwwz2c5J5VR3
 Dl83RpxuKxeDYgEykhNHSqLeUx0mjoQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NSBTYWx0ZWRfX5D+u8szgVVE1
 AdDSsYKrUDNixmPDE4gvqZg6bhP/sTeqA8DSMcWbbUvYecNIWk1VSjyQSf/Onkb3g4yO2G2NB/n
 lkuj9+S1P7qBSvEiVG9kK0+Clzo1v0MG6tBNYmJRvTGsyL/wEuvitVz3bsa4p4euziGGHOigBYb
 JROUcYu5njai3ugZu13qJjTWW3l1/rVbiQin3wDu3je+mNsMnm4VoGq1BXva/1qbDXRaT35YcTX
 KFJ+cDwn9L1c4EeFFxkhG4NMBj+oMZvcqWCM1rPm8POIWXhjchku4R21ScsskjN14ag40XvU+V1
 QHyX1gwVxkCapqHWgyXXCAH8m33YBvpY1qIKywdcusEEQC50JlrBr+mMkgvBVI6/2qt/cG8zfYk
 x1gHU0atOlc1HTTT4mWjGd0DyxiPhr5lk0f7Cjz9gRmz2loa8LHSP+VvnTU+hdz5G7QhRF/It2N
 sOfkrcA9OQW4LqUdYnQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 lowpriorityscore=0 clxscore=1015 bulkscore=0 phishscore=0
 suspectscore=0 malwarescore=0 adultscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160045

On 12/14/26 7:42 AM, Devon Openheim via B4 Relay wrote:
> From: Devon Openheim <devopenm@proton.me>
> 
> Add a minimal devicetree for the Moto G5S (montana), based on
> MSM8937. Enable the PM8937 regulators, eMMC and microSD, the
> USB peripheral controller, WLAN (WCNSS), NFC, the touch screen,
> the proximity/light sensor and volume keys.
> 
> Panel, audio and modem support depend on drivers that are not
> mainline yet and are intentionally omitted.
> 
> Signed-off-by: Devon Openheim <devopenm@proton.me>
> ---

[...]

> +&usb {
> +	dr_mode = "otg";

This is the default value

> +	usb-role-switch;

And this belongs in the SoC DT

Konrad
