Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797605187;
	b=wSRjeLpr2PuUlZqXOb2pErVTxyqOiQcMqb8qH7FN756OVTRekl+ugfw3qlrov6v31MgC
	 Ch6EgDJ3kWPXq6VH+Id0Zg6PjOv75YdxxBhU4aCbcQ+32v2YoKVPOPsnlqkVmHUV0d23Q
	 GcR22aVF9vfue2H+MgtuVI1ADTmEx2eGm0ZK4LitVdC3VGMgNSnlt+J3rohqX2hdyDaaE
	 KWIQkEfNm6YI+CH6h/PaLhzstVHm4av7HC0ONRMo/ISqKo587zvfS689P+kfkPx5NG+uo
	 VkMb2g2lADj8HAnG0tuUYI/CTJvrME/mSoyojP8oRJ03SAGAjl1MBZeTYnoSAF6AGGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797605187;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=DpEJ+wGpvbEdG3U/I2tfkz4yYNP82y34QYkqThicjcM=;
	b=qesQZiexy+UcBvWz64J6W0obn1Z32TjkSweC6wnQJW2uxds0wZ0FvD/lef+SWH/TqT6F
	 CJCmoXQmcrNTEushKYJC1svaM/stC5ZI1+shlr38e6EsuzUlA8a/p5GV/jEjrh43JNOjJ
	 3Xj6qZqh0Tq3GysJ5UcDPFmc7sBE93M5XenS+QYKpFqiwSt1ElyXeF6tDle4ahCtZvNIs
	 ORRxH6IIg0Nt07ZOVKk9eafUms+J9QaKhp9rtXH1giyXv0L8pDAAyo8EFbh3ujPUaYZJk
	 wa2bnEjWVSGKhaPhujWkeKHGym0BTzegun+NmVctzRBNOMT3n91Rp2+eUGTzDx4EWeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HVkxQEXM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gMe0+ylv;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D623606A331
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 14:46:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D623606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HVkxQEXM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gMe0+ylv
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIEcKvG3637404
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 14:46:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DpEJ+wGpvbEdG3U/I2tfkz4yYNP82y34QYkqThicjcM=; b=HVkxQEXMJMadIM0W
	N5PUsnwZETiElkqcxU04yzAlvPH1n8qiZw29N2A3wPm70rseGWsq08g4qjMUxAM8
	CZ/ipgzBwAlDn9h0xdpZAQ3hrq1hOHZGJ6SHPhtz6tJ9nPOQYpPiTQC0KbSF0JgV
	dDAAz4FgkD8YE3r1erbYKqi3w4hhSBR/fBop42OBJL4H/CVQDx99m7I89/xtu3v+
	Em02PQj7mHBBIdbXlBmpt0BVkwPenQD8raFo/dDVA1bUcGTBkDi5oeOlAo1v+QTC
	lApPsl8CkIU4DbSxy5UcEu2S67QIHJkbXfIHSdBtbJ5ruqihHVeHbKO6t1XmYR4h
	D/D8mQ==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn2ryh3qr-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 14:46:25 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-9a18a302385so98776241.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 06:46:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797605185; x=1798209985; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DpEJ+wGpvbEdG3U/I2tfkz4yYNP82y34QYkqThicjcM=;
        b=gMe0+ylvxI2U6gN03MmS4WAkStfLbzC3pk/RxETQ6UvAB5Z0kmSJi82y0mmdlylBku
         gy+70348lRJRr8wvan3PqpSqJPuxj/XAPJdZn7HJ044XuOid+woukP7hjq5/d1qnzZOD
         lynoBmzeyCesCBM8GEx1EGlVGOE0VlXaMhmAeRjb/mOD+TlZcSP9591PJbwqevjCkeKc
         sDCamIFASxglYYGyB1iIzyR6soaTeyxMs5OQ5t1XIKDrM3jpPVyjp/8r4muciPo8u9k6
         09Y5NW/yIQ8yYA3/HoSlgT054CKJuptvYcwOldin7i4B9cJhW5rgfrMZFKJAvSQGf3C3
         jMrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797605185; x=1798209985;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DpEJ+wGpvbEdG3U/I2tfkz4yYNP82y34QYkqThicjcM=;
        b=mFwL8LnocyyKroG1xSWpMS2zfTsAYEpffAXuNZFLcmDq5T/nLZxy2I189700qfOZCb
         wAGWgd/PJf0r9xn33zHIjzLFUmX6Xr53i/XDjIHp815WkJTZP4bvWFDvbdDYLKoFWyvp
         HBrJvPXtJTOU0jpH2McPdnGow2xAjKVBFlZB3qDTorglzqH3gABKMv4j9p4TGfXRPVjz
         KXb4ip3QSzwNMD0P/bpWOGKjJjxfw5aJmMDA527jt4BL6QNqnK7pox4VvPqhETG3kBww
         QXvFEHrnfV8WHUj4ykowaYnuMSkUzfW9VAk8LnGtoIxb/iOcovmqfn9ZBgoUf1hMhJD7
         WGZg==
X-Gm-Message-State: AB4q+uFLNdPvsRMsfXc8YuvxfmG5SHqjeTuyMdzBXnJwsEPxONQ6MIN1
	EcQQjPD+vW3DSIRPcZnA/WCuglV3XIOfnBG04FhdSyQx6zjXvZxCxaY41UvOGO8gKOm7gp3sR8D
	a1bU/BmJgJ9YdyMqplpww6EtJxo5m/SWB8hW7ynTBa9EgzJWZzwRTxJzjP3+qTVsao1RH
X-Gm-Gg: AZFdTZdQo+7eySjsDeG+yS4NF7DbZjFAgKVOuXAqgjVu3rHnDzrynupw51/jJ9XxxkT
	s8XyQIgciGpWwq2ufGZsroGDeS3S2/Wu3BE+Pn61URWIL1GJFn0GT72xJHN2rAaUHdbMxOr7QFy
	8HP0wPYQ6wH3KsQXGYxeOXrKRgckIh4ZuMu6WxzHre6NwnsYGEGqlxMDbVD3gk79FD0D9fzjY/V
	L9+qmQPbxihWwAQ4Xw+GPTBy5IPoGpwCFvZAYUIb+/xT/RRlgD0IQ5Vd7s4ikhLuTUrMW4jg7x6
	PT+tqLtdn6JEGEQWyUpssUhZod6d6kggTNZpqUPo44DnWqmQhps3T0y4JWYvRYHCMaTnt9QCMBi
	zdR72PNkTxj4YyqxA4RxF0DH64yb01n3qt16ibO4M50ofO4cSpsAJ5nQQ5P2VSEtjUwzHyuB+d7
	fY12ZflA==
X-Received: by 2002:a05:6123:420f:10b0:5f0:2e48:e418 with SMTP id 71dfb90a1353d-5f1bf8f6b7dmr2978819e0c.0.1797605185020;
        Fri, 18 Dec 2026 06:46:25 -0800 (PST)
X-Received: by 2002:a05:6123:420f:10b0:5f0:2e48:e418 with SMTP id 71dfb90a1353d-5f1bf8f6b7dmr2978772e0c.0.1797605184513;
        Fri, 18 Dec 2026 06:46:24 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cae302sm271541466b.6.2026.12.18.06.46.19
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 06:46:23 -0800 (PST)
Message-ID: <060c55de-344f-4adf-b58a-67004f57e4fe@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 15:46:18 +0100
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
Subject: Re: [PATCH v5 3/3] arm64: dts: qcom: lemans: Add PSCRR NVMEM recorder
 node
To: Faruque Ansari <faruque.ansari@oss.qualcomm.com>,
        Oleksij Rempel <o.rempel@pengutronix.de>,
        Pengutronix Kernel Team <kernel@pengutronix.de>,
        Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Wim Van Sebroeck <wim@linux-watchdog.org>,
        Guenter Roeck
 <linux@roeck-us.net>,
        Benson Leung <bleung@chromium.org>, Tzung-Bi Shih <tzungbi@kernel.org>,
        Srinivas Kandagatla <srini@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-watchdog@vger.kernel.org, Liam Girdwood <lgirdwood@gmail.com>,
        Mark Brown <broonie@kernel.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        =?UTF-8?Q?S=C3=B8ren_Andersen?= <san@skov.dk>,
        Guenter Roeck <groeck@chromium.org>,
        Matti Vaittinen <mazziesaccount@gmail.com>,
        Ahmad Fatoum <a.fatoum@pengutronix.de>,
        Andrew Morton <akpm@linux-foundation.org>,
        avaneesh.dwivedi@oss.qualcomm.com,
        Umang Chheda <umang.chheda@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261214-pscrr-provider-v5-0-cbb8a18272e5@oss.qualcomm.com>
 <20261214-pscrr-provider-v5-3-cbb8a18272e5@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261214-pscrr-provider-v5-3-cbb8a18272e5@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: jptWTnX3WB_GUgS4mw2kdDWuflwunkA-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1OCBTYWx0ZWRfX9kwWDuebzPFo
 5EsncqmG6893qlYg7JZ1wo2uTmaB/Y2VZW2CfM8pvjDjlfcB3VLzaPYZeaMzdUS5+VmemVzhu+G
 iCTSmxNDpif4jGoi1E583EyT1LV2de3nUAOOz9UC3bNMzJk5KORlaP60if3bw4T/cahnXJmuYlG
 LBt2IKLtw/39fvSg8IY9kVYHpPvbBjnDtucJgPTAlxpWyN8G9fMlSFb6h0uXx1kWd9WDQOLfZnu
 hWSMeGb5rMK1+vtL1aiy3c+aq/DSAutUAhdUO/pbTXnt5ckNV00d6k4h2J3loHZYhO2D8vlFvMo
 m4/HNeJY6yJal0Y076nHhQW9pLL9VPkYlQVStqgUgTAt3CaD34XtC127TlZurOin1pFF3iYuX63
 UEWYgEgIJAOBgltNH/m9gdIhtNTrXO/41UHIQ4LeyZ6gl0E1eeEbpC5XvglM6kilBTO3WZOPag8
 9h6EcvOrLvFUjxs/ozw==
X-Proofpoint-ORIG-GUID: jptWTnX3WB_GUgS4mw2kdDWuflwunkA-
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1OCBTYWx0ZWRfX20p30DEOWTia
 bTyVnfoQXrNn7uzXmFy9HOwp8pbRgm+5v5w84tCJ2hJ81R1Y/xZY+1MCHiZN038MctFQIlNEOAE
 MF6jycRykf8MV/HnjpTyN8A6LgF6w4M=
X-Authority-Analysis: v=2.4 cv=B+EsQ+tM c=1 sm=1 tr=0 ts=6b254741 cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=Edih3973kiYwO-0ptdgA:9 a=QEXdDO2ut3YA:10
 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 phishscore=0 lowpriorityscore=0 impostorscore=0
 spamscore=0 clxscore=1015 priorityscore=1501 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180058

On 12/14/26 10:21 AM, Faruque Ansari wrote:
> The PSCRR NVMEM recorder needs a persistent storage cell to save the
> power state change reason before shutdown or reset. Without a described
> NVMEM cell, the recorder has no platform storage where it can preserve
> that reason for the next boot.
> 
> Add a pscrr-nvmem layout under the PMIC SDAM and describe a one-byte
> cell at offset 0x49. The recorder uses the lower six bits of this cell
> to persist the power state change reason across resets.
> 
> Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
> Signed-off-by: Faruque Ansari <faruque.ansari@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
