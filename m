Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796651040;
	b=ZP04XgeVIS0+mDLx+JZs4BmuzP4nSXRhn3Bc8Atw4247anWxNLqzmchJQZF4jDmXu3rT
	 ua2s/AAttWjoN7j+cFkpngnUoYHYAtWx80fKgfAj5lZwGwyOVAbnRFBztJUSVE4Z9YCtR
	 YwaGmYP5n0E4QACJgTqduXwVbMM3rpZP5zrZaECz+123BTit9E/G9+whHOHLveDt8KqbL
	 rhV4NqlGxhFq2jVAgl2PrRyZZ69u9ZU/FUzy2JhA9Mh3rsZHeIo+fJ5Stwp32RAGdiSaJ
	 rtN23LQ8rlKTugdoPy30FBQw+pGuASygOsL3T7aPCKXIVeKWHVYUw0V+oviMAwehe9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651040;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/8PAAYrnov48SG7ihK+5i3bxmCHQjTvRb+Lz7qoAUy8=;
	b=ae338T4o5ZqPQmXIfvvikRygt1vQjOl6eSSF1/OBYbUdyeGkXTdsMHqtkHtb4rnO7wXm
	 Ynme6sYDPJ4gJO9BfuPsf+JPqAT+5/bd6iL22lsA7YDbI3PuYMZ6lPSfyAlzer+yTM568
	 AO3Qav9CXhKZA8Jvo9z5qUl/WCkGbqTUqIcC4VBcqp2yEbmVvTHNJgqMN05NR3ux5Gprj
	 JCHfU/MVk6nsCapbTiymXUmLTdxgIhy/tMOe/aUX/U9oZbm4RJfyczms9LEXAm1EzUjbW
	 yNIO1qcVS8QNVhBsC/h90DhbciogNojitIWK1SEmNxS8G4MWwHSiJgpmdBgfWmoUG7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="U/CeXGLd";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SpfcLyCe;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68532606A685
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 13:43:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68532606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=U/CeXGLd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SpfcLyCe
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7Arv743839905
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 13:43:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/8PAAYrnov48SG7ihK+5i3bxmCHQjTvRb+Lz7qoAUy8=; b=U/CeXGLdUslXW2ct
	UEGFPR17xK7po94jcPwx0k4gd61r87SlsWhyTuHB/f2/xyP5dN8+mpAa3XOlFdXR
	2her/aE7bq2aBZpUEDWrxAZHNwJB4EJjPJr/icuy51nTvAIvOA/oYT3a9vW6NsSj
	UC3tPlhhxalcmeN2+sHDqboYs4XNFjG3E7XQPacTkM2QMQrtmbnFZEsrYk983Zs1
	zHGMBgHDbXxjx3MnNTzersZ2N8tIYVTlxJ5zcmwYHqpxVjvu5qw5EQAbXtM4b2pR
	nY0UdQ9rZ7gbjDjHE4dRggg2/mXV/rhNk/MQE3xKwLuBtVmBWrySFHyGqOpkxtWQ
	ndF+wg==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduew8k4q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 13:43:58 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7cc4149b885so2551024137.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 05:43:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796651038; x=1797255838; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/8PAAYrnov48SG7ihK+5i3bxmCHQjTvRb+Lz7qoAUy8=;
        b=SpfcLyCeh/xvUREmvGhQ6xnk32rFiJnyv9rZPXcDJPK+Luuw/n1CkEUfe/2me5Tsua
         T//pJE0OsILAHz/dIoT37tmjWollxGPqfcR4WNUjAOFyzNnvzdfiB6JvHqUm2cipkY6i
         xqvXskF/NPGfoVswbTiZNDT3Iz3zHKx0CnpbxlucqK+rfJXY/wY3cVA1BgKDD4YSY9+4
         XVZPBNYBQiXR1nq9gugPQnAH1e98qmh/vg+pLf8HSkbenHFysZW0l8d7eFb4q9o6Q4fj
         iYE97+ujlVxNck/kepHH1eU/pFfg86YY9EXVy0FCpKU5SFMxmja2AawHK6K+fwiwCTyC
         QmwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796651038; x=1797255838;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/8PAAYrnov48SG7ihK+5i3bxmCHQjTvRb+Lz7qoAUy8=;
        b=MaY0fGrKLOk1aP7lZP2oILUjn3yWo5/OsEGrvxcOTC659smSA0dqyzkFF2qWgtoiig
         t2QXMV8YKnP+gf2ifuc5CPT2LQn0mqASWdxTxM7dXd4Sa3JMU08DN5uvVWjH7PMbDBpC
         C5dtFHwslL8jjp8UHbleCvM+rJo1bPGe2OsCkRK9609xKa5JRSTgZVLD1MsRuzMXp3gr
         +2IoXn7fUEpqCXjrZX8PXx4PVVuSDlVRL/eAE4fAkgTHuVYEXGC2ISBrKG1GCygvIMI4
         kE1/XWNL0htK8hOM0jZ2rJ+KtkWg9m93f0L8csI33IAhi2Tw4ycKhS591MlX0O78xrXI
         rBfw==
X-Forwarded-Encrypted: i=1; AL+hErGHHW6JXHw5alrOEYdi0MRtLoGOycRxiPeQM/dcwevTJmwsErObtuC/dbEp+XzL+MgZ0nagDtiKWA6E1vkF@vger.kernel.org
X-Gm-Message-State: AB4q+uH9A/RzYcdrvA+nm9UP2gI+I8Dgq4kcTWkcUdQP1UclXmpNM0AL
	iAvXQKiElJFb73jgObmg6ztfjNAfSJ+yTnhaFLBPLOsxt6W/sR1ssHOXGNRXGvKgKh/LsPxtKE+
	3FQw+e118s+Dq47Ay5hl3qC74NDnp74J6Um+plX4zIXR9AbW0ZnJAe0t6lECNwniWnexP
X-Gm-Gg: AZFdTZf18Dkgz9RSCCxVWAwag716gmy4f+S0reIJstNNrB+UNZ50f84Ap5zerEIpjjV
	16qNxKDJR6XiTzDWG/SQkI/hWoupjcjAANn5AmPlhKn2ZIxqjj6tvFm5V78iePsfhXq2U7oKlSb
	U1eE37OuUQzzSNPyRKZVUjpntav5DLG2jThG6M6H57AJOXymxegVu4dmnzYp/t0JoKmuCA85od9
	8C6IhSp5LvtDKtHpfI/FWRbalYzVPUlHVW7aSb4NXbcyPmuKackY4Rl4b1CGzSrfDzy4TqYDCon
	hvZlRTvGCqOcWGuFDhRT50eLu39YRa7bkEf2RlQbTMhETBmvN5VBCdkj5PEn59FOwCx1ovtWTHt
	ohP6R5LZGtEhkDp0XidAWVR72OXOlncWZVM7KH0apmb4nhRHLJUWgeCSxBsvYkvmzRzZ7uaONKe
	OWcM1k2T+IutweEmnaZIgip+9YSqmdh2WKLP5uIwYLHsXkTRaIDDpmcVHu2HmUsQ==
X-Received: by 2002:a05:6102:2921:b0:7d2:c786:5a95 with SMTP id ada2fe7eead31-7daec74ca6emr8828724137.13.1796651037570;
        Mon, 07 Dec 2026 05:43:57 -0800 (PST)
X-Received: by 2002:a05:6102:2921:b0:7d2:c786:5a95 with SMTP id ada2fe7eead31-7daec74ca6emr8828703137.13.1796651037122;
        Mon, 07 Dec 2026 05:43:57 -0800 (PST)
Received: from brgl-qcom.home (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17426821asm24509880f8f.45.2026.12.07.05.43.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:43:56 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Zhendong Liu <yzddmr6@gmail.com>
Cc: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Melody Olvera <melody.olvera@oss.qualcomm.com>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] pinctrl: qcom: sm8750: add the I2C strong pull-up bit
Date: Mon,  7 Dec 2026 14:43:54 +0100
Message-ID: <179665103192.68059.15452818632117681422.b4-ty@oss.qualcomm.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261205-upstream3-pinctrl-sm8750-i2c-pull-v1-1-38077e9a2d42@gmail.com>
References: <20261205-upstream3-pinctrl-sm8750-i2c-pull-v1-1-38077e9a2d42@gmail.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0NCBTYWx0ZWRfXxQxPrBAKzsRx
 3qEyGGvVo1zH3/DIXsyi6nJsFEejDRWqATg/UE66c7VgJ7fu/8CgOu0RkunyJJ5EowyJeDG1s00
 kUQnT5vcV6ZEWyv5RnO/qqJuITPPfv7GbLTckCdZLHRDgjcwNQnGxGHtGYNVQ4iRLgAJ/WmablO
 Hd8Zje9z1sIDDwpAH5awpBaoVHMUJz+UjA1V4+5TdMB5z31deQr1fUjKhWJJm6Rx7ozLQYt1VdP
 t4qJ/QBaeF7AskAkVqN5wKGIxB/d377GHeIr47pRY88ItnWJzaGezJAhKbk3pXXLw2JwQpLCD+O
 HY/+SxAglFmAeuta3tfADDFYI4qLACTyXGkG8JYgmG0oSG3U7XrplwkZNa+ZsXw1r6+yMTskUQV
 YSgty9IDOUbKtuQ0FzIvjkzRn3t1x67KnsuWoSKwYZh9ese4gfPIKmudGFJ1JaBNDU51xdsrBtD
 zReNEO3rKaDeynXTagw==
X-Proofpoint-ORIG-GUID: -DJ0xndNY6WELFcf3HeUoW7Te0Qq4ZQS
X-Proofpoint-GUID: -DJ0xndNY6WELFcf3HeUoW7Te0Qq4ZQS
X-Authority-Analysis: v=2.4 cv=EYhd0/mC c=1 sm=1 tr=0 ts=6b16b81e cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=tqHlmtHY2VAmLO1RjfMA:9 a=QEXdDO2ut3YA:10
 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0NCBTYWx0ZWRfX9Gkp3cCSYbAS
 u5MpvNlSNndg4ffXpLg2eZfmPV17XNDoJBeiNZOlln1sNtQEHkjN/GsqFC7y3oq7/91LfCdGYAE
 +djz3JsokhwLDeBE1ShSlgx9GtKpIzI=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 priorityscore=1501 adultscore=0 impostorscore=0
 bulkscore=0 phishscore=0 malwarescore=0 clxscore=1015 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070044


On Sat, 05 Dec 2026 18:56:16 +0800, Zhendong Liu wrote:
> The SM8750 TLMM has the I2C strong pull-up control in bit 13 of the pin
> config register, like SM8550, SM8650, X1E80100, Milos and Kaanapali,
> but the driver does not describe it, so "bias-pull-up = <2200>" silently
> falls back to the normal pull-up. sm8750-mtp.dts already asks for it on
> the QUP1 SE3 pins (gpio44/45).
> 
> The downstream SM8750 kernel writes the same bit for its "qcom,i2c_pull"
> pin property, and sets it on the SDA/SCL pins of the I2C-capable serial
> engines, gpio44/45 included.
> 
> [...]

Applied, thanks!

[1/1] pinctrl: qcom: sm8750: add the I2C strong pull-up bit
      https://git.kernel.org/brgl/c/88518457ca9a2d306ecc71135b1789833b02e0aa

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
