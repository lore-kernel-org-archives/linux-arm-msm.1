Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796228591;
	b=sWYg6tWwRqzy4I3nQU9CpdsTSgxLjp6l8c5lG6wawd2LHrSTV4xR9pTdjoR3fkIa8SrZ
	 naGh/EseiQuqxZP/DN8kw30+vdbeqy50ev4z+k4H/ZVu8t/Sk66GsiP9UuUtHFzOHz9xq
	 xEw0lzbpGPlv1ac8wm8S15CnzzECB1YohupnGPYINa/k9BYRJ3hC5Yd9qGqWCHKR5hS2e
	 Pd20/jpI9Ikm4ny4TZkjOoFDWZNhBCqlnb+eLWTos/XQrwYIrW/0ChX82eF5ZlUffX3sz
	 yZxfoE3Mj/p/2iVBprRq+P1VfkyoK2/1YPwiX+JjIvpsd9jfHeFjcYwUS7Wx1pZ0qLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796228591;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:References:Content-Language:
	 From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=VJGB883N6KL+ekBdH3J3sKjx4UYRLtSsVhWT48iG9Hc=;
	b=uaTmKiBHDW7+vkfSGena0gL/hdSjTb85I/l3JnOa0Y2FpEQkLpkoge4bvEOx73brp5j8
	 WZFMpr+Fo9RLqEKg+LAgFiyLeCNUVZ5MyCe5SuuyTM5ZkTpM2WgCKpdtOHqIndMjlsWMe
	 IUy8X4Aya5fiQ+smExYapw7dtBVjM5pAm7nKYSWcE15bNxKdF0AX5Dg52HmIVHHoxW5e9
	 8nhaerCOe6XUK8CmQ1K/fM9V0rO5tdNX0fh90BNFDsm2Ok0Rs2pKuUrH4hOttxaKy3Pw6
	 jfTDt8qdRBeS6dAK85bRwf6CGWk/8/ev3cFoOuh3gT2UIn9eXUDlddOoK35LzxdtsZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BAMF52Qk;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SSyjnYcF;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6613606A323
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 16:23:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6613606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BAMF52Qk;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SSyjnYcF
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2EQDO21304554
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 16:23:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VJGB883N6KL+ekBdH3J3sKjx4UYRLtSsVhWT48iG9Hc=; b=BAMF52QkB4GfZNHq
	eDLUkm2OexSxHopQ+HAXQ1ZbKC4LLvNGkTJ2lirREWaCCf/TV//qXqvmuwl8zuon
	M+s0DX25N0S0jCqiD1b87QlKZiuRictMIZhkJThBoQv+LEmWbhkHhwl5m/li/8Vd
	bKRJCjKT6qGFFqk4+BuPHmGlnIfg5xfmXXbaaKkprFPOTHSq94rR9yMhzTVm2UcV
	5OlNmNupalCfpw0dg4GktXp7ISHg5jEfvDWt0d2FwkKIkV4fg9Z0GM33snYALCXA
	hd/fwmIFhT4V361PloMXxcKeEmgfvt1PyRjWvqJdcYA85OQK6mU/98R4NexvRDl5
	mQgGTA==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaj4319w3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 16:23:09 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5ece1a3bf7fso551555e0c.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 08:23:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796228588; x=1796833388; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=VJGB883N6KL+ekBdH3J3sKjx4UYRLtSsVhWT48iG9Hc=;
        b=SSyjnYcF5yMdToOI6csR9VIU7oe/odNkrMzyM/6w2PI2pulPX3at5VS78RJalYBFrc
         WNvWclPWrRj/zGu6FJObAwZIG/A9DnmmVOO5Gjnve9aRuYdBbTc+h+jL7BKje1yHP9oc
         oj0meqjs5naFWX1OOTJhgErhfEjTOCccWlvF5HAJO3IxdcshCFBQ0aAuR/FUmEKIkWNM
         vqYewBkyNGQOCGedBDwbypqiZkcSaK1eYLRek0W0uX7YaSlFWyyAZlUt/yQhBqnlghK9
         yx320sy/fPqQNDY1ZpgOpjUoJmh28hEn52Hlv0t2iKBDLBdixfqYB7QhJ5r9rwRJpkBH
         V46A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796228588; x=1796833388;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VJGB883N6KL+ekBdH3J3sKjx4UYRLtSsVhWT48iG9Hc=;
        b=aQhpQ4Thzf4fnY2A4Ct+VQEpdbbLhZVh5S6jxAqHHA4cFPqzG16nQU/w2lK2X9CPG5
         m8GByBTm86sWRaP/ytTEIbTKT3SxsmASbpx0u2DanCqBXBRSeoKt5vT6APFgWrlxafF6
         4P6y2JXTT5iKehjzDcEE634hhOlhQ6mYtPfWVRZZbx5pBLmklq7yIzeey/8UP9Aw2r4J
         KBrGA+DXpHOrR4EdRRbNexoX7wqopf4iV3VcySbXKq80zKord4+J6xx/sHlbgHTae6PY
         KVoXt5J6QEobi1ZARTWok3tEX41YjYgxQcPpjIEEvcIM5kmAntIMZoPfg0WSPcGx5Wx6
         Qo4w==
X-Forwarded-Encrypted: i=1; AL+hErEufgCe+2S14HYPEbrYDpE12eAijZEYc8Qfu26tQbuek4H4sq8YZn6r15Dg15XVjx2yI4uKtHbWn/GIPqDC@vger.kernel.org
X-Gm-Message-State: APuU4Z8twMZec0i9xKwUevr6URBP7DZhal/TTjiPmyIYkNYDP2K2i9zG
	BrBAY9Sx+hI5j3/z9I3T799HJTHZy+/akBOkdrwRv7jtM8ad9zLaXvLzwvJ7KAOH8sKOQ1O97TV
	FU/bY0SLppv0cpafj0v0uk+e6BNd+PwlxYFKqAoq+NfxMEy2cSIxTEyaFzzpzFOLRcemB
X-Gm-Gg: AZFdTZffgdzughNegkY21shFL+kTiAeTiZpwp242RB+lF1w2mCtcNcmjh2ypkvxkhZi
	J7mNOe7/+tOmscJy2xZ0ZNlRSQku45w6V6mRx9e75MojDG0xKo+6E2Q9DZNkr1JO54F0s1mEzwg
	+vZ8dX8ahKKz6gTsaqUR3y7UfHCqTQv3Jx0gjP/XS/NIk3MET5oJDRNH8obAwxGg9OvzAqrC7u4
	KqbhTpOeJcLEFdGPAxrKkk0kUNnH6d+45xjcNjoy4K/NWv8ZLBRSDolf3coYFo0kCmx3dqHZiBs
	IYMo8uRUlfWtPgDRCxvGm4eQzxN7y54MrdZYOZZync0ClHwMntpjYpskHM+P9fHa0tbTYDWPtOV
	nJLi+MY51/kJocEdNInEYSVvqja8e43j00g7BVH1invFNzE8UlCi+7Ft/A/TXEZ//B8IRHA==
X-Received: by 2002:ac5:c00a:0:20b0:5cf:ad27:3a67 with SMTP id 71dfb90a1353d-5ee8af8d7bfmr32494282e0c.5.1796228588196;
        Wed, 02 Dec 2026 08:23:08 -0800 (PST)
X-Received: by 2002:ac5:c00a:0:20b0:5cf:ad27:3a67 with SMTP id 71dfb90a1353d-5ee8af8d7bfmr32494228e0c.5.1796228587664;
        Wed, 02 Dec 2026 08:23:07 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513aebe94fsm1339937666b.49.2026.12.02.08.23.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 08:23:06 -0800 (PST)
Message-ID: <ea255147-c15b-4b95-8062-3fee53dcaeb7@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 17:23:05 +0100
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
Subject: Re: [PATCH 2/2] arm64: dts: qcom: sm8150: Drop non-existing
 enable-gpio in PCI
To: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        =?UTF-8?B?QmFybmFiw6FzIEN6w6ltw6Fu?= <barnabas.czeman@mainlining.org>,
        Dang Huynh <danct12@riseup.net>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261106173719.276668-3-krzysztof.kozlowski@oss.qualcomm.com>
 <20261106173719.276668-4-krzysztof.kozlowski@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261106173719.276668-4-krzysztof.kozlowski@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2NSBTYWx0ZWRfXwofTdFKdEhKb
 mgAuce1VV6DgbjzxqktKKZXmK6HS097l/b9mnXc8ol5tcXJfNkj3d8nwTsIktWtvDEt+vLLVrN7
 DPQcwKGcu7e9sP7KOQ0OkncBY4Nz+mcoXlBCSu4XopJLG8V5m3xIFsp6HwmC6UK44gCNrvF0pbN
 qw6B70barWEvWpr84SShPAgSqkPe3/kmz1PP9ANCEqSmFlhfOEkK6YlZH9IHweUuiE72YXi8RBE
 tgLk2QxvOWJ/4X8YGf3w76ErMGQA050Md/w4oNJbW6PepOUCKaJkHGbhrN1kjlTKg2EjMOMZFR0
 tkr2IxP1uz6Fa1SS8GdVpWtTPqb/YgLHwhKBKz6PML46a1IQSLgJSh0DbuTZ3NLHPcJLUq8VBB3
 GoFyu61Dafpm+JR4xBB177rpFVxKds2lsSIXtaR/0L/azhaj4mNN1NuHQZxgZupxHcJgruS5fJW
 cGSY3dLtcNEC3L8daiw==
X-Authority-Analysis: v=2.4 cv=X7nHu2Te c=1 sm=1 tr=0 ts=6b1045ed cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=gzbE7YxsFfvZY9qmZLkA:9 a=QEXdDO2ut3YA:10
 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2NSBTYWx0ZWRfXxQJKtEj5Fgws
 XcJebaUR0o5V/T1iG/u5BL8zmS0iQxAhhC/qTahxq2ER3neTuz1kkGFOCXcnlhKnvSQfSbJV6Zg
 trXcWD8XxPfomSeQYjrscdiQytonxag=
X-Proofpoint-GUID: B-AgE9uTvB4pUhPsgj-szdKcV0hX9bXB
X-Proofpoint-ORIG-GUID: B-AgE9uTvB4pUhPsgj-szdKcV0hX9bXB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 adultscore=0 bulkscore=0 clxscore=1015
 priorityscore=1501 spamscore=0 malwarescore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020065

On 11/6/26 6:37 PM, Krzysztof Kozlowski wrote:
> Qualcomm PCI bindings do not allow enable-gpio.  Linux drivers do not
> use it, either.
> 
> Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
