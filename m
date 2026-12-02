Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796228573;
	b=PdoErR3lJgigV/2M8qAHbPjDPBoMedwZjV4pHqkf7woE4cMSR6FjnHfJjescUqDRioVv
	 PX1nK/U85Fpk8Ob89k3yeYKpRC2TJLNOJXm+muiqjKHSuoZ5vxGIULbGchBR6JaToEuFf
	 EMYKQ+V7Y/ZZQzH9jlSdWZq2BsQyfGhfv4MW7FNbo/El0xRE6f34FifJb+do6CFe89xv/
	 KkLWmWb0X81tCXCNFBY3BM8LUo/6CbdHJ9Ug35QXTWWw3KR0ddycVaURbm9jHfo0aHsmH
	 vgSHCX8kHuLRh/17rZPumGCgTX1KOhsg+BnhHbKD8WNf4sW0g9pOGTVr9XPJQczOhqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796228573;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7GJoBzQi3CJN78dAYBeJxlqQlOHGM+thXZwJOKA64rc=;
	b=HCx6llNmCuKFGE18Vv6c9Vip3mpKfbjjhKTyEC/OaQeVWAFh3EQpyFBwLRxe9iq6Hb1B
	 k0rBxIoDUBg+oZj168XXMVN5fSD17bGRKnl2hjeJqmvQSMfo8I3v+vdE9ri5aGRm36Wgf
	 mcaeRGDcHm/qaoQNbqN9zonYUkoM0Z1TfP+NPD4HNCD/fGbb0iZ+3rr9uGhh9LcEdu0iM
	 +z2cZ9Oa/J6/2NUMqmKdq5Ip8Qr6fJ2XXM2XBneA4Cm4kTdFfgkjEhk+xlerRy0DpfIwc
	 XnT5f198V/qYckfBCRrt90mGLDGllJXtBLGuY382Aa/zflNcyWZwdOL195+g2ofJ8oA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XTpNpQCN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZQWLy4Zv;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 50A88606A31A
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 16:22:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 50A88606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XTpNpQCN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZQWLy4Zv
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2EQ7RA038431
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 16:22:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7GJoBzQi3CJN78dAYBeJxlqQlOHGM+thXZwJOKA64rc=; b=XTpNpQCNNpRKShGj
	ZTrOzhE71KWd03i6BbIpD/EWAkwKZAib3ZQTGgitcsjlXwGBy8IKufPPvpIiFzir
	aDf1ync/nZ1pFo6Co4oVmUelelx5FM/tlO7C2RBLKjGpsrK+8BFLsEdQwYTf+Sav
	QsMEvH4Rr9cBRcrr56S/knDlMCeBqHHAFyWQs7qrNEODz+jPcWyAF7zT7HoVgJ/3
	W0A8O0hJ3Ub9MdNbDyvBrhq4DemRAQNiSV2WMOhUgEsSSWFjLepLdjGCwX1Sm/t3
	Fgqd0QU2KvL2bmUGIx5aqp6So/kZjxkd/FKoLT60gZWhRnp0WmgYY3OncZ5ijTjG
	alqizA==
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com [209.85.221.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jahbx1hby-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 16:22:51 +0000 (GMT)
Received: by mail-vk1-f197.google.com with SMTP id 71dfb90a1353d-5ec78f43e7fso704128e0c.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 08:22:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796228571; x=1796833371; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7GJoBzQi3CJN78dAYBeJxlqQlOHGM+thXZwJOKA64rc=;
        b=ZQWLy4Zvlg6pX3+gq2PLTWHqSBu9WGgK52oEYUnd4433v7GkOm8SFSRxUzTokOZ0Rs
         h3KYs+BQ0dMv6ZE2n7iUV99kH2GPwOVD7K4nBL3EE7jODbe+6HuTKfTzKcZ5iD4pm7BP
         UkvbOcWPfg51b52OUsfKLE9+xePRJyCiHs0vA8k6XoFty1oTULtJH00wvvQoUs69jdR1
         Eo85ZfiBaTHL1fqb6CtNDOiSKVxhiUyLvn7saNJZOoaXZf9B9/zpj0LY5t0MuaFSSP9q
         sKo5cMbNghgEdwa21AjyBj1m/791ardM5Gh7jlpjYdfmeJNBdkr7/lGHlWYdZVUktZyS
         /McQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796228571; x=1796833371;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7GJoBzQi3CJN78dAYBeJxlqQlOHGM+thXZwJOKA64rc=;
        b=Zq+l91YD/tQ6nTc8zkPVAqq1hV0QkWfboTXR++vDUhyDFat0a1dI2STmYMcN81F3O1
         uW4BIBIPZcRN99BIJOhozfQrMGDTOCKebKR/YTSAJkjVUIzCjq6K1edxWo5FCLYy6lJw
         mf1eegDm0SKbmut/vgdNXi9OoVhn42eFLpQ2+T14PQ6s5IVXsRa+m5zA6VWPVt0s0VvD
         4iHQ7hEF/KqDg94hX9BKROomz/O9H/1TzYB8deFCHYshBrOQdjaycoGqjl2p3Ye1F6IX
         be9wFPnAy4a3E5ej2s3YJhNsQ4cdXzG+8TaadUF56wbpwtSg8GbjKr1PmIThYl3zJM65
         5eow==
X-Forwarded-Encrypted: i=1; AL+hErH9y/8CYVcLMtfY81Y1dTqZgtif95HPMu25QAzgizoWN1FVnetoVXgb4oUYAkp+u3q+vPfG2TNNbJyGbSQE@vger.kernel.org
X-Gm-Message-State: APuU4Z+WA29yPrIubEHyYENn058cyqyk4VzmHqtLsVeeRkClY47byOvy
	olyGLiRC/h5CZ8T/RxwLYN9u+vIhytRhTdU5coTxeAmhug0tEKIlayLk/2murGlZBFtb4QZNP6h
	lRhjyz/uMhB0s4zgfecT04URdwOjT6543kRYdkK4n/OYwCplmUOIdAWBTjkhjcOlmBvB4
X-Gm-Gg: AZFdTZf2rbRtUi9vXwKonI4qwYmo8FxDwCH1G2l3+CoRSYsmYGefOOnpnWIsRtcKtJM
	t1UBCnW+bvRYbLdPeyWf0DG3X8FgV6BWbpD0hNuYn536s+UgMoq1O8XJuMQpP+boqnq0Z4Ee6sQ
	/MHrsNhWFmCCA982VwzFQ0QL2ICxUP79Ud6anIvemCAHsBwBB9y+yYrUKwpLpTZW1dckkJ3ZKJm
	5VmCmVA0glcVogaY5Pef5h3k0WjDYPgxIE01CYwvVL6E/xpXQNjlVSqUhGZfHtczDxIa4J7QL2+
	K7p1Pl7uEA+3ofsNYP8wqnRi5bP+TpylDbpLh4hY0NOUjkIK04yMgze8KY+dopkq0/PzJBSdtkP
	ToaThj14RT3lixotFxv+PjBa5FwoJqykj87FqmvH0rBaDUTkr5UykPCTsl6SS4+erSHFRjQ==
X-Received: by 2002:a05:6122:4a01:10b0:5ef:d97b:2867 with SMTP id 71dfb90a1353d-5efd97b3b39mr15992664e0c.0.1796228570547;
        Wed, 02 Dec 2026 08:22:50 -0800 (PST)
X-Received: by 2002:a05:6122:4a01:10b0:5ef:d97b:2867 with SMTP id 71dfb90a1353d-5efd97b3b39mr15992628e0c.0.1796228570047;
        Wed, 02 Dec 2026 08:22:50 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba37109c58sm16106660a12.33.2026.12.02.08.22.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 08:22:48 -0800 (PST)
Message-ID: <0e5d12e2-2c96-4684-b876-2b12ef33f292@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 17:22:46 +0100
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
Subject: Re: [PATCH 1/2] arm64: dts: qcom: msm8937: Fix CPU4 thermal trip
 point type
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
Cc: Sashiko <sashiko-bot@kernel.org>, stable@vger.kernel.org
References: <20261106173719.276668-3-krzysztof.kozlowski@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261106173719.276668-3-krzysztof.kozlowski@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=K5+3jCWI c=1 sm=1 tr=0 ts=6b1045db cx=c_pps
 a=JIY1xp/sjQ9K5JH4t62bdg==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=c92rfblmAAAA:8 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=a6sXKgqrZAVWfV7ot34A:9
 a=QEXdDO2ut3YA:10 a=tNoRWFLymzeba-QzToBc:22 a=GvGzcOZaWPEFPQC_NcjD:22
X-Proofpoint-GUID: J-aBTWfir_ifOdp5Ay7n0vDOpg_fi2YX
X-Proofpoint-ORIG-GUID: J-aBTWfir_ifOdp5Ay7n0vDOpg_fi2YX
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2NSBTYWx0ZWRfXwCpLomvEIbk5
 cFxW0jmbQtbhtigR+QMfeh4/BE5ScW/slKTIOSWqEqU4JcybmlxME4VYbPhcfGwNUz+rRelVxyV
 fWCIIrgWTWjzWVU9amcrr+DWoIaPeaM=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2NSBTYWx0ZWRfX6kLPJ9y5hTnc
 o5MSO/idLon+b7z1+sIw8SW34ly4zEiFV5A680WL8mHcmwGW3sGZZeCEwI9/EHfyh4KaDDypZ0N
 X3oi2rAx1dUF4ipRP339W73uW+wb/XpDJHTJReyAvl2FJK9MGscZN40W9tO46kARFMdUw5D9Zuj
 22ajVdUYVzkkkC8SJswK/xfUTaiMEqWxzv75qYqVq82Bd9pgXKUxOCj+cWgdaBdv7jQXqT93t1R
 dNE6SFhgbGFOq6zNctIa7k2aP5J3F5pYSuKMnwsxF/xZHXJHAnt70Hn8LeUcqnGXKmiTgGv2hwz
 VdV/7VRP/Ucn6ElwsYsmBz98+OXy62NMCENxGZlARbzFXDfoTBhKfmcBIzvm6QURfPzoapM/YR/
 VldpYk/2LWAdx6N96QdVkV+CAzgs4W1HVrqEWWUQxJ8wg4GnUWBXxmkl158KsVYR78Q8Za6s95e
 NZNq3MneZKOUuS66NCQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 phishscore=0 spamscore=0 impostorscore=0
 malwarescore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020065

On 11/6/26 6:37 PM, Krzysztof Kozlowski wrote:
> CPU4 thermal zone, unlike the rest CPU5-7, has reversed types for
> 75 and 85 *C trips: the "passive", not "hot" should be used for alert
> triggering cooling device.  Wrong types could cause missing thermal
> throttling of CPU4.
> 
> Reported-by: Sashiko <sashiko-bot@kernel.org>
> Closes: https://sashiko.dev/#/bug/linux-3ae74c01-648b-445f-9a65-114b2d3b2ac6
> Fixes: a829f6f2e8a7 ("arm64: dts: qcom: Add initial support for MSM8937")
> Cc: <stable@vger.kernel.org>
> Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
