Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797320676;
	b=D8vdjfLOaY8C4IrIIzNA1qtSDtd3eCjZdKAhhzmoEPI7B9Zdk6K67e447j9MuQUzUHTf
	 P2hcmNYK3OqP4xl37r1ExStxROt42auECyMyBaL+jpax3YzMe0r6BhIQyF+Q/zv7vr5JG
	 IgosCt2/SQ5BKsPfgn7yrT+5EcTQM1jLfEw/2DGmA8zI26fIZ30LgilF27YpFkwdYzt2c
	 OGrZsaW43dKQs3DHBR+k5uORQNWkX74P6lPGXukNRUP792GNr1qRb+cDXcjCSq3JU1BBz
	 ZAXCHmD+MZ04a/p+6B1HfBxX866/90WCnsJti2NyWAwYqh1G/UQd692PKve9gH3H41g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797320676;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=otKKHKoXpqFb+YRNprddTy0wLoT0Sma/pTOZrah5wz4=;
	b=KmI/qaxQfQI/wcGM57tHrsDXC6EDRl8ziEHdBcgFUBtHSB3cU7D1bQ7jsc0019yvmanh
	 1o8kistGknw+XrEFsl3OhFVX3xbT/SfioBVxH6JOORwu+Xls6CNKVTSCm2GqojDCnunJE
	 hp1Temxpdgqs0hxokGRL2o7llbd09BSosT8y3oNUZkZe+Gb+Q/mKvWudMSe0zLxXRSb4e
	 PFDvdGdwBFB7opoJt7JyLEs9X7vX/CXHFwWC6EhUuHoFoIlxJjBe5izuq/rwgkaj+sZTe
	 rkU1U97hOZsN/Ih7aS0JbSxMtHwLUnwTUkCXy4RGwzDOcjtrCCLd5jGu3UDlXXTn2jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OR4xhKNo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j55PLGtd;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A493606A327
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 07:44:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9A493606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OR4xhKNo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j55PLGtd
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF7cnLr3917518
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 07:44:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	otKKHKoXpqFb+YRNprddTy0wLoT0Sma/pTOZrah5wz4=; b=OR4xhKNoHLd9PwnS
	skQxsGvptGMwBuILg9nbbUdR2YYVgHxpMRNrijB3T9Oy7fZgycoXdATUPBvDH0/c
	2YfonL/E9wbAaXEiq/JMelLso2YnLcofKvIYYaeKCifS7qBa3/P4KT1fGl+4Cza9
	CroQgT3x8i0AdxjOFYnZz7EVPq3w+bmT5GJfrisuLp/DTeEtoD4qxMadEuE27yxq
	rn/ii2xaQqpBn0CODryG80N1kdSnVWO1PKPqYzRw+Y1PSHE69ZXWDDAnZGsXsGx1
	GDov0M4UIyhg+BcD0U8iToHnBwtxMM9eGJugE6bdy3XetfFYQuS39MXwtSfCLsNh
	EddiJA==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk1bgr0qe-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 07:44:34 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e1a621de0aso386793b3a.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 23:44:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797320673; x=1797925473; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=otKKHKoXpqFb+YRNprddTy0wLoT0Sma/pTOZrah5wz4=;
        b=j55PLGtdsQFB37J+VYq+seDyt/zfpYelVRyXoSjVp6NzG16ro/XRlMsG3kbhlP+BiP
         WcI3ZaZnc2k94rGz64wLbbAT6wxloPg6Fv0wCRcGLFB5RXXnWjyp82UI5nR139xqwVzu
         zUiAx5BK9pRzLR580ZvzyX6Z4JFCGhrCc4gSB8dqjpwK93OTDg55/raE0U2s9JkrH6qe
         YRKZw8AYvEfsCMMM7+uQQZa+dTurLGA6CIoEchW5HxyXhJ0mmr95jgZKlHZN9G1cix1X
         Bq5My+p9s6Sz2rYSF3gtHPFKinoBigOgm+6ZP4OplWYNSEE/0d7XFOX7URLB78zp62t3
         peHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797320673; x=1797925473;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=otKKHKoXpqFb+YRNprddTy0wLoT0Sma/pTOZrah5wz4=;
        b=zYhmkNvwYPZ9bhnGAIQtcJ20npGTJj4KrrYX+KLRmYVFHynO4+Rfhl5N0capyGrLad
         HZpiP2216ZkykxxwUAzqoWfgwk0moDgvJewGmLG0s/mnIi9Tie7PCAy87WWDQpv7X3aC
         71n7eNlSDbgHninhBtLi7XHOhMEUkjRNRVHeWQn5ddnbPUYBYcOQdwaq4w92eVdWKIXl
         tNCGlQEwFoss8h6UCa7eBzVhMuCJVgFcshCzSUesU8HNFkW7vgwFhqv+su5WflJdHqE6
         T1kptuYGhra5WduL6H9NASwY0msSBlIs+52KDGeGFbbZzR+qHBUmpZ2GWEdyXmT5vcWy
         wjsg==
X-Forwarded-Encrypted: i=1; AL+hErHAvUR0+kniUPAStlrbP/WV/cDWSJGP2cs3RETa0nQwMmqzshcj4kiM4ZPXnBQgfoTEM8GaDWWLLR1V0ejH@vger.kernel.org
X-Gm-Message-State: AB4q+uFac3ZrmWXY6O3/JTddHDtVmau+GGvwWaPmcytx2D8PcobMN+w2
	gILDdIdjIenryJiBOXbqJ3tL1txEd2vMbdvcaYp6IBLvVI8bRKkhpXiYh5PnjoLuPYczWSZYWmG
	SRv/2YX4UkuK4dY1cUuUejpJDFflmtxCEPETWcuXO5uUfZQlsdpxtmaZtXOT9u5diZ9/u3o4u8b
	mI
X-Gm-Gg: AZFdTZcwkukVV4fbW/SMW77p5HG3q98rgQNTWf23qUeP5J2hRyCuCH8SMXFOZe6XaZc
	m7cRgEkoTFrQUXL+kyR1MWKr4qGB2iS8hIc4P95E16sl1nPxlGrMGzEbYhYO4OTlSlTqO8kw4OO
	Rksbb73p8eqopgz9TQGgPN0OavVtxTTm9MYuKzMCYE0GBB2CAMZtHWw90+VVcEPytYkA/tL7gCa
	7teaqpEUo4q+w7ZgoG7hGSPb1L/EK16MUWCn4oDx/RTBcUc4Bqk1qeQLC6cViHzdhVjCfdywCId
	YZ3qr7D28nCn3Gf8J0+Qn2kLHKFa0ONO5D5ZEeOs08LFK8KFGCjJmtpE5YHLK4qNU9APuPA/HvQ
	kkm5N1eXaQpqZqg6nDfxA2YciDQ0CP3/IF8HsOoPHfFUeuGsdndjVlqmrc7+5TjyBPeQRzko3vf
	rt7yj8z7OWSxZ7
X-Received: by 2002:a05:6a00:9505:b0:8b5:a10a:a3ea with SMTP id d2e1a72fcca58-8ef5059341emr1258586b3a.50.1797320673545;
        Mon, 14 Dec 2026 23:44:33 -0800 (PST)
X-Received: by 2002:a05:6a00:9505:b0:8b5:a10a:a3ea with SMTP id d2e1a72fcca58-8ef5059341emr1258572b3a.50.1797320673080;
        Mon, 14 Dec 2026 23:44:33 -0800 (PST)
Received: from [10.219.56.59] ([202.46.23.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7608c012sm1128610b3a.2.2026.12.14.23.44.29
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 23:44:32 -0800 (PST)
Message-ID: <d1afbc41-df06-4a9c-83da-1432c0f8ecb7@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 13:14:28 +0530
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
Subject: Re: [PATCH 04/14] arm64: dts: qcom: hawi: Use hex for fastrpc
 compute-cb unit addresses
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261213075441.37369-1-shengchao.guo@oss.qualcomm.com>
 <20261213075441.37369-5-shengchao.guo@oss.qualcomm.com>
Content-Language: en-US
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
In-Reply-To: <20261213075441.37369-5-shengchao.guo@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: J7-Z1ND65ngIZVuyjZAbI7mJEp2slvu4
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMCBTYWx0ZWRfXzzhqwsa/4lWn
 iE2befuu1yoAkCKVazbAEoQv8bVCsDQ0MQLX5E+raAy8HXvNxlf6VVIwiMgopcjg538cE4hrwv7
 p6xXaswChRfTyOS6i60GQc8Ge9VH2vY=
X-Authority-Analysis: v=2.4 cv=X7XHu2Te c=1 sm=1 tr=0 ts=6b20efe2 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=RUU-80SgXfBhImk50fIA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMCBTYWx0ZWRfX1VTyMVGHLyVc
 Fhewci3rv5jjbvrbrSZ1kNB0IiHWb4LjHIHEmxBuwtgwKGnII26P4flWjKWqY5rANcEvwtMga5o
 wW3TdlhYHtcZ9XQzjRpD3za4b/t4uitaW6vzOH8UmgX5UoLyEoFN5a5zzL9QMuLBKF+md6M08Xl
 1LG1sBrdORe/yiQJrXXxB4XbJ+fePqb5KCjK4ZFthEtSQv6lZk8pM7IvtzbTQeyUEzlCBtnL+/d
 umdWKPobq9niRyrW0CUSpdCo+It8s5X+xoJUe/NytSkxPjK2nurnoRaX4f2fDJRgXByRX1sjzAd
 j1BXKmnW9gT7ncFAuFfF4/iWkfSCVnmMXMlSikTl7Fu6ybv4G8nhCQS2ay6zPYvp2Qmq0cKQ1pr
 AXb8/8IDAiKNRVogtfygLBtY9zXDKbu3eE/T+SmG6rVJzEORFwcZw3cUacvPcnklcopt+Lamd7o
 UzQXwB+xq1vs8B2HKAQ==
X-Proofpoint-ORIG-GUID: J7-Z1ND65ngIZVuyjZAbI7mJEp2slvu4
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 adultscore=0 bulkscore=0 impostorscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 spamscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150030

On 13-12-2026 13:24, Shawn Guo wrote:
> Devicetree unit addresses are hexadecimal, but the fastrpc compute-cb
> nodes for context banks 10 and above use decimal unit addresses, e.g.
> compute-cb@12 with reg = <12>, which doesn't match the reg value.
> 
> Use hex unit addresses and reg values for these nodes. The values are
> unchanged, so there is no functional change.
> 
> Fixes: 6045db811eb4 ("arm64: dts: qcom: Introduce Hawi SoC")
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
> ---

Reviewed-by: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
