Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797857382;
	b=eMwGdyYWChReKmxyfzjhLUxiWuzCXdClAiezkZrEB2cyeqQLuAMsweE/jMEb+in54l9w
	 n7HeklBkfLRYcxqr9k3Zts0TqRhU59OVJGC/EU/E5611YoUIuO1Igwloak1GGhKNtZLIK
	 tAY5jvYDVJRn5bnsqq1tlR4uoRhECbQKzPdXG1pTzJGROj91Cwd87kTmsd4i5e6wrZGva
	 A9Fyzu5Xxor5WJCOhpewGJoGHlczjJyZYHlVIbiNX/Vc2v9R1ZR2g10JLB77nja1NX6LL
	 C9qIUqZ7vTCszko6DdXb0Ckd+2YkjSoMU3NatolVw2uxFVv0UD469cMkSMbKLEshAJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797857382;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=SICmkpJgI/o7Kttj7F1m7BGz5ZGkixOX2uukM2RQdlk=;
	b=yHE5n8Xe4ApZg1DUwLRpqvacym/xGfDsICMHhBkUeAU/YebjcLDa3aOuyi+1KObBxh38
	 k7FxUHY4ze7XTZU3s/V+jeIbP7vr7LpVLmogvnQtP7kQlmKyKLdILKMpOG6/uvHqHl5c/
	 5IJLL4JJ49bFKH0+i2YLpOWdmZjKdyVjbRwb9MhG77zNRsArKnF0dIx+4Sdq/WQYaOAXK
	 TcUNLkbJv13yTsdCCxwzu7gh5G+0wt9dbDSZTtcCmEXdbvhULaSXNYLXqkkE1eOqrQVB6
	 MVZTPQN6h3S64qiuHimz0lxf//nzZR6DdZlOY3tVNwvOVxqgINisjvwqSXPGelWSyJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Boh5QTz7;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TTdNboZk;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27C90606A31A
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 12:49:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27C90606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Boh5QTz7;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TTdNboZk
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBUr1H2924237
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 12:49:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SICmkpJgI/o7Kttj7F1m7BGz5ZGkixOX2uukM2RQdlk=; b=Boh5QTz7RDwlFeLQ
	citeTzQDmInJakhaeyCJiMX/mPhyP5VfZXF23XtZhguELqmcf06/FwYK2yimAIRl
	433wFR6Q79r6aXvsEinv/zXDn8ro3iCjT4OKbz9AVopBl4IyxRQ2512TjgVMM95n
	nj+n1qh8tjC7FJGD7sevi3kFQkdHZV0pVCMfg2r6lBbli/e9GzgFdmqwvYh8pYBA
	dFEqwKLjqwfJTEBm7ThQ2UPlypM75xTKQgJmcsaYXfbg4qq3Ag4/tOtb1OzswwHq
	d0kTocXoRk0570RufCPG4h3TOW0gJxU0j5am9RjaJEvpNUw3eomlbLm5j8YcZK+Z
	Z9xfNA==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3js7hq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 12:49:41 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55f5dd405cbso7120471cf.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 04:49:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797857380; x=1798462180; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SICmkpJgI/o7Kttj7F1m7BGz5ZGkixOX2uukM2RQdlk=;
        b=TTdNboZkLztsbPjNdZS/qPmShY0HXuSOR3G5SIqgPUnYqxlgX9zH/59Iu9k4oXS6FX
         LlsRn6GvPEhmoh+rHbyEvr4ecUp5BYjtkTijOiJfIwzULzE8L7cUuswFyW0cLpGBu6UX
         7WJgmCajBZ6rw5FSIvpyP5GpVnBUFlkYNDhgN6SDgKaUiz4johAMdOsfjkSamftHKMFu
         n7Ft+gz0S7eCxVWzqZBfxOb6pSfylnxZt1+RSOfds9FBT8MtoW9KxkUrBJ6onaoczhcQ
         bW63kY2tytaEJrBGWsQxFeib48ae+1ihtxJIa637XxY3+sy3OoMOfOjDsBUEaCIcuekD
         zg2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797857380; x=1798462180;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SICmkpJgI/o7Kttj7F1m7BGz5ZGkixOX2uukM2RQdlk=;
        b=Bnh0LaXSuI0KZRJPU13uwgV1oy3oZV7dWMbVfqEfOvjqZQ0nFz27VLXHE566zCS+Lp
         ej25f/QiImxSD3IP97tZrfKs9WV3ah9DTs7p7TgOPyXMXQh4AMr7RzxLukk8woB8N0SL
         G3VLaNEMMUqj7u/r/NQV1dIQEEDFRJsm7LL2ugcbhJ76j1KzBVB/qMnxE062YP05YF7s
         8s2cE0gMk39/jENeZi9uZLIbVlTlcO4lKbvv43/R0UbqkVkndptQYTpm1oreX83MPtsM
         sLW6dnQPmPcOM2haCl9LjLycYXd/TtwqJNKLtv1HQ5Jl1/Sv++OutZ3wZEEq5sBnWx/7
         MrSg==
X-Forwarded-Encrypted: i=1; AL+hErHMKTlGB1x/n+t/HFJnGPx0dXLIjCU+zy246DNY5eYeXdt/urhVFmC/WP7Cwz4V5vEWTcOzL+UTfiC7jIUi@vger.kernel.org
X-Gm-Message-State: AB4q+uHFtLUSK5mE4UCeq0HGOnlbG5r7brHPFaS7WbeuMt89f86X/HVu
	mzQvPHBwSqvMWtFNcFSa/Wi2Du0bGw1365JDTQtzwu4CwOWG/DCCvhiwDWuh1TGQ0Dof2SOcvw3
	xxKTcbQ3SqvFf55T9tldJHd9ywZsq6GjFBVY5FBPLB7eTEALitgaly5KjiAJjChs5ISJJ
X-Gm-Gg: AZFdTZfl6PxEgaQaedEn4OpnRPNtMRpCYAkdsQ1iMhZprNfGGkeaH6ohKjnVj9RHxLS
	cfcJzZpoZC3GvnPmvUMSjvySFR4ebxMovHvjPcAHoGrd0kr6cx9noUkW686Y/EtC1Fwe5AR5E6y
	2DDSWa4dh9DSdvE5Gnk5y1fh7VSovnDX+ndxcv2cZ6ctmqNeLHWKgr6CenYKpYD/8dcBO34YZa8
	wvQw+D5Dg4a1VIE3CLUIE0fPE8Q/FDrd+LIpnHfYAfUu8eU1TqUrSgayUDiNxZN7oox2TH2Ow6N
	q6U59suUKPgqUSQjN74d/T7oUWCjDkm9wcP++hJRz+WmnFxDKFu1MCQIQCfXg6Y5OE0JS6GS5g3
	h0XIC1ZriFxUNShj3l7IS2FA8WWg13+w6JQxN+hIRNGpsdmuV71tRGA/USrGILg5CYPxwnS0lFP
	nwJ0oyFw==
X-Received: by 2002:a05:622a:7bc9:b0:55e:ac9b:1686 with SMTP id d75a77b69052e-5606a467ef5mr128038211cf.0.1797857380505;
        Mon, 21 Dec 2026 04:49:40 -0800 (PST)
X-Received: by 2002:a05:622a:7bc9:b0:55e:ac9b:1686 with SMTP id d75a77b69052e-5606a467ef5mr128038011cf.0.1797857380085;
        Mon, 21 Dec 2026 04:49:40 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cb4a6sm173538166b.14.2026.12.21.04.49.38
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 21 Dec 2026 04:49:39 -0800 (PST)
Message-ID: <0802662c-92d2-46e7-b3ab-81a76d0479bf@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 13:49:37 +0100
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
Subject: Re: [PATCH 3/3] arm64: dts: qcom: sm8550-sony-xperia-yodo-pdx234:
 Enable Iris
To: takanashi-tetsuya <isenasakujp@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261219223238.1640076-1-isenasakujp@gmail.com>
 <20261219223238.1640076-4-isenasakujp@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261219223238.1640076-4-isenasakujp@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: Llgx0HVtBoGcXFdrNhwhHxGAx9crHd_W
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfXyC1b0n2FUmFX
 +cpcaaOw3Z9jhHGICcnPdKYnSQtfVFAbc2i9qMxvU86AVLJ5VveOoBBZdP7cAB7LNhNWw3rLPvz
 EMEJEvqzxgxFA70JcfXhKmYvGq13gCo=
X-Authority-Analysis: v=2.4 cv=PuoG/AM3 c=1 sm=1 tr=0 ts=6b292065 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=bsogVcIeFkDkBoqyzkYA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: Llgx0HVtBoGcXFdrNhwhHxGAx9crHd_W
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMSBTYWx0ZWRfX5cXcq86KtCN6
 7e9Px4YpdM6xivHfUpWeXoczshcSRbcAYXCybjkURaSTtHM153aSp6dTC7UOneJknCowl83K8nb
 QyxQmxBdjGPyg+/kSM1OWCaAq0UMyw3SXbWlyUGTUiEDel8EQ5FyZohsQu904AY9d+PZ0pcTZA8
 GXSMdqfO2141uOMEY/qdwuDrz/uBs2saxgsLPdkbEt67dNpUjk1aL5lVwiXlNqlMxWfOV95OvOi
 W6blIOKTx4HIHQ9vyOE8It+qqkKVKrfRhrel3hbN/B3t157exDKvoTmHi/WTu9q/n0rLKcTRnEf
 NePRA0TwPeqTXEl2nTpPUZH2BdQOQ2iON4VBOjxG/7/Yxch/eCXxCzlPQZfdfK0zmCmZAZhbTZz
 9PlHYksebDKvK4+goSAojomMcBB7XlwpTQRJl1/SkRid4iGgkHp9Oq/QbGidCN+hDF6zMU701zi
 CY+DXAO7FauuLfRbt5g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 impostorscore=0 phishscore=0 spamscore=0
 malwarescore=0 suspectscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210031

On 12/19/26 11:32 PM, takanashi-tetsuya wrote:
> Enable the Iris video codec and specify the Sony firmware image for
> the Xperia 1 V. The firmware uses the existing 7 MiB video carveout
> at 0x9bb00000, so the SM8550 memory layout needs no changes.
> 
> OpenAI Codex helped port the DTS changes and draft this message.
> 
> Signed-off-by: takanashi-tetsuya <isenasakujp@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
