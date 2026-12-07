Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796638815;
	b=f6fGiI12LvPqFmQL11E0xjsnygxVrL5D6jwWxi1oyo1jHuwAbmnyY30utoiduR4RNXXC
	 0uBB+6oknhgcZvuZWCW2PwGNfFLZM3rvtX0evZXBekNY22fLgFAj7c7aZ3WhWHgmHAjHC
	 Pnh3fBWJuC0fS1p6GZeGMDNHWxNUNTeLxJt3avrsmf1U8/+ARRuoydsKk5cWSP4sFtaMx
	 4EuwQSzYleQvSgMcybsuSimV+d3c1Hw8Ru221Tff3LiMfWnrv0wE/PmKyExf6XNl5XORf
	 ssn7OkQSQLHJ5O/xbErFoNIgkqqzA0sCEfQSkev4oWLD2ecJj9WZWq/KallVGGQJPyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796638815;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=aDDPh+P5OJSyY//JcIvl8ATNq3MvStQY/Eu06WlwA14=;
	b=4zrsNkltOwS7eNGWp2PB/jfB7nIxsd08W1QcSb6imXMdx9AwvGCAec7cLovjyK8ZWZki
	 ogZ6L0tqAb8vbksA0H2Q3TqaHMMr7ZIjAoeBOqtfyIyWKfmEMuFNjlSP+1Y6BoIpVGcOD
	 9CyqJu45qF4eyK5JJperblF/Uc9oqofVW5fB8f7JJNVv/KY95RqPO8y8LisBB2sG8BWU0
	 wMHDGdjjvLk7zYaxmvydWA9IKX8fGDvofcjVvB3uRqwHjI+xO6trH7hWMI+KLPP2arHAt
	 NEKwiqsMywjl9rIAKXi+An75RpwFZZ3wgSlKk7t9+0z+fcm/1pgXJfMkhQjyUXGaR6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mNrPq4Hb;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BLsQUJzB;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA8B1606A322
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 10:20:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DA8B1606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mNrPq4Hb;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BLsQUJzB
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B76kRl3333851
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 10:20:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	aDDPh+P5OJSyY//JcIvl8ATNq3MvStQY/Eu06WlwA14=; b=mNrPq4HbCoYpwvxN
	jPQC6+nw1LLuWNytxeAx1RL+NbwdoCIx4sqTKdtDcIMXabRMUH/lnZMM3N6IVNuc
	1scwGXyPhxG4eykPf6VWLpDyQmdzZHm2oY/yZAiTeqYwr4v64JAHMpsIDfAEpKr1
	zkZqy8MvJWdbSF2zYkeb13k6+E+oBAaqGuoJ+4c6AZOHI1l8eTg84YzvbU6Dmjcc
	ldDwDV0bHEaITRwLlrJ1S6VesJMue1njhLv15AR850xdilwXZA8J8kCT7vvGX1QK
	a2ERap/5d0VTUlbIU1/rBW0kCiGc+azZUPxkBgqGTMWoqfCuLjGLPl1jsCZlIhxQ
	lyprMg==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdqt9h0n6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 10:20:13 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-99e0b2d9ba4so2791746241.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 02:20:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796638813; x=1797243613; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=aDDPh+P5OJSyY//JcIvl8ATNq3MvStQY/Eu06WlwA14=;
        b=BLsQUJzBsZtJiVlN2iBokoaLSWprGGy5andnYAdDwXikwa4ogpskCrdJhwAS9gaNdG
         kE8ptuEFEOToVpovqXyh/I3hPNJuYwxs0GYO4L53f9sM+sm7TzFnOLIQMFdE9z4suF8j
         ZVn6rG2xWt8MAx9pDSIKybsiUeQ2xqAjFF64Wh3k8KLyMe+risry7fMr7n2TaZrPC+nv
         HOLNzTE+w29gnIRdfZ7lFjQ0nxHAHg7nAXKdYYLOV6oIt8dtDyeA3zAmLRaPPuDJl4Ps
         ACimN9bHNtsdJ/6HG3WFNUU373Y1RHBVBhsvYl/0LsIODNNZqncPGU37wQOIa42PADip
         dzFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796638813; x=1797243613;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aDDPh+P5OJSyY//JcIvl8ATNq3MvStQY/Eu06WlwA14=;
        b=Z0BILgh6YVY45hPdCkww0ThIo/YlhN+NcEL7dbwvU/s1KhVGCRPsLaYZQMspSRLNzA
         6aFpGeL1tfobejkZAuzt55YOW1RbnL+ygXpE1DRajdOJT+WOckj9rzYrYVs9G4canXF4
         67ReVggxPim+uLlVRkIcC77No06a/x+zumBxydaV/THCcs/0iSbrXqqNl7ZSbhVbY8DT
         K1bQhXv07L7gxxqfbXRSxmudwTgL6VvFegwkdtaiqJskJ70U+1gdDCjxrxtaEYaThJux
         O78PHTOUE/z70p2DqpeQDEdstHr5Y0DyNsdkF99gnCYnT3YaAbQ5FxKFCxj5yiQfGsZP
         mPCw==
X-Forwarded-Encrypted: i=1; AL+hErEt3u3oij8CveQiNTIjkcGBzhqzgeroaN47wEvsOYe32LqbATphvSg2RvYh596hMLQF+LHGA8MAIt3fJhr8@vger.kernel.org
X-Gm-Message-State: AB4q+uGmOcWzaLn9a7WTx1I7M/IY1aSAyRlZuqvZyyP8vT/LoUvGIIsQ
	ujjph1Ij6OY7i7tWDsXDbq6h2Eh7jt3R4DqJun7NE/OoxT01FQpYDeX7oepnmvScQa274jp6Yta
	IUM3VJbYdz1kcYB3iThKVSloWhxeCcTXJbFYObX703Dw0xL1cE7w92mCwcAVhW9BDRY0d
X-Gm-Gg: AZFdTZdGozb2cx+XnSrIW4B/ZmAxvBVbBtzsmO0z10Z40LEAQiKyy9DOaFSElBtLxRT
	GqTZ92KUB2+BBQ/jBHsXxCQP3zWIZZNnA/ZXggy3WdcUJsgwODVmQm0IItxxE0q0JdQ7R7vLyFm
	3ZOx6WRo6dvPxizZtso/uja4jrjgbhpgGRjNme14TCuRjxG98FEutpD1xZhFXAI6fd1yWG7dZE3
	8PFYEInc5pPQMZE9DHFclTzZ+Gs9US7RXPtouCUaiPA90tbKZ6sUcXJ7j9c/UA/38jwpdrAsUKG
	Abi8tmPxQiwcM6k3VCDLqdQMQZu7SgiNKEBCZ1lxjc4D09pil5+rnN8BhwhFQsEORLq9ePouodS
	Om/EEfY7h8b8nUccHDH5doRD0c8apuhxTYbUKCa4rwIjONhRGZMEoH9J47agv8jDEjRIWlPedXf
	7x
X-Received: by 2002:a67:ff8f:0:b0:7db:d7c:d5d0 with SMTP id ada2fe7eead31-7db0d7cd8fcmr3179322137.5.1796638812966;
        Mon, 07 Dec 2026 02:20:12 -0800 (PST)
X-Received: by 2002:a67:ff8f:0:b0:7db:d7c:d5d0 with SMTP id ada2fe7eead31-7db0d7cd8fcmr3179302137.5.1796638812511;
        Mon, 07 Dec 2026 02:20:12 -0800 (PST)
Received: from brgl-qcom.home ([2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1738cfb63sm24139432f8f.37.2026.12.07.02.20.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 02:20:11 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Suraj Sonawane <surajsonawane0215@gmail.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Srinivas Kandagatla <srini@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 0/2] pinctrl: qcom: sc7280-lpass-lpi: add ext_mclk1_c
Date: Mon,  7 Dec 2026 11:20:08 +0100
Message-ID: <179663880693.34910.4697438194559043897.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261122173449.21009-1-surajsonawane0215@gmail.com>
References: <20261122173449.21009-1-surajsonawane0215@gmail.com>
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
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzMCBTYWx0ZWRfX9Du7bR7TOyOM
 nD0aEd8nFs9ppwfB1mXqnQxh6SIssCrAidT/+zYIVNX/85VKmHD9+5lbfK17r6ACGtt6kUmG62+
 iiBs0TnHga0zWXFBivVai3Bnrr+yvQpZq7gH77mJaevDF57fwuOrdM3Pv4ms8ErWG0McomPc7dp
 ZwqZ92+eGl+8g73HB0paEOAZOR15sVVWhW3Nkk1Ph6c+65BCGnI0EE4hs/W9kOa/nDgUHNpuqZf
 rVNr0qjbMB+DFWV14N0fxhQW2r9meivZuDRXJnp+yv5y2VOHp5nIDwjNg+VVVN3sVX3Wv9omR7h
 hmFYCkaRL09e/ditzCN2BtrQYwjVX7scO9hEb6p2VpXLveESSSp8SXdzyl1Z4xTHSzXxuCtRpFt
 tU6rZu+JHAIQZoJmfeozzuCkPEPzsJyoyfkg2lpM89l65WccJm1Ftr1VcWofshOad3t06dUPkk0
 KRW4PIrmKD8SYiPCj1w==
X-Proofpoint-ORIG-GUID: F6S_iFn-BEixZ5o1uRjxUGUod-uYH0RS
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzMCBTYWx0ZWRfX6lL88p5p4me3
 kaGB1r0AQwDya+2dSG98wlqRKvixboqM0NVphjCSGnZWZPgEs07OmodYbcaZduTfLw88ftuIHlr
 Po2ML73tMEMZecmQA14h2wKXXxBW6cU=
X-Authority-Analysis: v=2.4 cv=eoBKXYpX c=1 sm=1 tr=0 ts=6b16885d cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=iw4zmT4IdOFuk6adJDMA:9 a=QEXdDO2ut3YA:10
 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-GUID: F6S_iFn-BEixZ5o1uRjxUGUod-uYH0RS
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0
 spamscore=0 impostorscore=0 malwarescore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070030


On Sun, 22 Nov 2026 23:04:47 +0530, Suraj Sonawane wrote:
> SC7280 LPASS LPI gpio5 can mux EXT_MCLK1_C, but the function slot was
> unnamed and the binding did not allow it. Name the slot and allow
> ext_mclk1_c in the DT schema.
> 
> Changes in v3:
> - Fix commit message: do not claim existing SC7280 driver ABI.
>   The driver patch adds ext_mclk1_c; the binding allows it.
> - No change to the code diffs.
> 
> [...]

Applied, thanks!

[1/2] dt-bindings: pinctrl: qcom,sc7280-lpass-lpi: add ext_mclk1_c
      https://git.kernel.org/brgl/c/b82479f15f0d29e0f8381d53aa845a15904a775d
[2/2] pinctrl: qcom: sc7280-lpass-lpi: add ext_mclk1_c function
      https://git.kernel.org/brgl/c/d014db22a214edfa8bac62b8783fd3c813ca4649

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
