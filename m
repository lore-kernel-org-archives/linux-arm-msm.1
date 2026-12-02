Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796226929;
	b=ikrXLqJCgNt0tQs/uni1YYI75AfmhZHljnWjS9PdmyHRo2xKzb4WcLFp8oGQUuPaXTCI
	 6yWTv24go2NtP6wFgaOc5exerWZPgnW0KRSn5JibHWovCe+v76Z+hIBul0CfZZ5gH1E29
	 sq4xE5monTeM444WJoOJwM6ScKTorcZMTFW675BHveqz1vbCm2BkMwytm+JM23j3zI/f5
	 Pu45aIpPQcL5wnAMIvkv0+ll9sh7ssVRDU4ndSFe3gQI0ngrljjQIXRsCa59aJwL616EY
	 C2NOkG5YlM2bcgjDZdi6Du62KelFMfTJeTv/VOKArgTdIv9rSBgiNhnbXFSooRzBwmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796226929;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VrUMBjomGcBJUvLRD3Wp+HoYosJU3vmy2FSEuhMawPg=;
	b=wiUK+c3fG7DYKxdefU9K+Y8q5g1RVb5t64Wk4btfBS/z54ZHTOPnXLG61H+EWHdGxaVw
	 5v2U0sZtPV+EojYYVEalmbgmrXmLmUACs2PRg9oDbKZ/Ii9BTLeSBYIpfBWmZNITB8tlf
	 YjvNZSF4YbbA6yuiKVRQNxPXBDZpCGTsbzLQSJv9SjZ/HUPKU+PraOyUHB+oglHSt4HgX
	 5dWDqUhiR+/xqEBsa5hPOTFWaGs+sLUgRos4havbSiwTKKKhLDT5RCD83SCYnrhLL13dK
	 QHSxKYjB8W1uZjB+vXreEYgiSiput39HcaYMcxdGy3Gw1S1TqRh/mLRvQNjECWfGK/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Tn/GAVd4";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MfUEuEgC;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 662C8606A322
	for <linux-arm-msm@vger.kernel.org>; Wed,  2 Dec 2026 15:55:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 662C8606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Tn/GAVd4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MfUEuEgC
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2EQHED1054594
	for <linux-arm-msm@vger.kernel.org>; Wed, 2 Dec 2026 15:55:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VrUMBjomGcBJUvLRD3Wp+HoYosJU3vmy2FSEuhMawPg=; b=Tn/GAVd4pSpUOnTn
	3N46iZYYggCZrRqAWa3bh7HH88m4Hea7QvUYUpkYIlewMoKI6cxmibKcNkz6+f5v
	gK2VIA1hOSYbE+OgiDFNA3Gk+tTSXgIEPMQcM7pYKd91RqNsUUiyF+YoJHVDbJ04
	B2AV5YQstSkKUyBUyAax/cBlyelDtultmOHJY+1ypQQwaO81i2muY+MLgMVPqLge
	L/YDrQOiVWsOTWlxAs9luIGPjZeAd9Kiu/NlCvDeTGR3G7lA6vEo0FWaC+sDhyyR
	GREI4Yt8/VGfLKo1Tjd7ZgEl6rUfkMFbeVwOogsi/GU4QLipBQM5fzIMs53qLDjr
	sxhlPg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jamhyrm49-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 15:55:28 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-943fffbc5dbso113286985a.0
        for <linux-arm-msm@vger.kernel.org>; Wed, 02 Dec 2026 07:55:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796226928; x=1796831728; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VrUMBjomGcBJUvLRD3Wp+HoYosJU3vmy2FSEuhMawPg=;
        b=MfUEuEgCcnjZGby5DfT5KkxbZEp7a8kJJN7sQg7zxZSTm4q8lJ/Wjyu3oe9KH8CHPy
         jIf0GwP1gwynI59YxXPu0ceMkNA+laxNbouJ5Ln6f6F/KkBC0qo1XMgm53rSnGKlQRXN
         57HpgQntav0F4DQ6oDGUh7ieXCG84h/EIgGinjwEYY9I0MP4PYe3cS4QTf2D9JdVtrGg
         fIwrD1T+VOdIptyOO35FaKk4fVA7xgCmWbhOCxX7Cs4pQm8O6UVb/q7uXRDriQcg+ofz
         f7+pEar7j8Epp1/Lr9TKghY+UDgqdpUSTc8O1/XLraltTLt6JKtx5whRJMlIcf68+iQ3
         F9eg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796226928; x=1796831728;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VrUMBjomGcBJUvLRD3Wp+HoYosJU3vmy2FSEuhMawPg=;
        b=pUVInW1ZhLC+uA43QAYaiKSEzRtT1zyx9RQx4eFUXxbAyOK0Bq484LbhcrBs5X1P+5
         ntoaFsBw2+CFj21hVJilH+stHD9uOhoty49ci9OfDtOo8Z4rsDU1J0PqCJiRji7SOZfS
         55OTwMlm7LgnV6+zkdkQHaDyJ8wHkrL6zM6byJXx0mahqnhNEhoipnQRpfdxWICZBH20
         BQsUI/nXcPOnHSoDYEj9HmUBe7N/t4BBqnkXm0eA5MjOTgNHOQUTGxCgruhlrf45cT+Y
         5XYV24vjhp1S0ZTo4LxgmL5NQuHjFuyoIYZwdXZScImaayVkUJXwnOe0W4MfA7xxqK/e
         LiHA==
X-Forwarded-Encrypted: i=1; AL+hErE544LPC+Cg3tOCBW5v3wEhZrIKMv51Ny0nRqfMHeabTEempoP1TxpeQ9QVlMa+r05LbCFD0Xbv+fDbuCMZ@vger.kernel.org
X-Gm-Message-State: APuU4Z+FrAirULV5yznMNtLBdIj2MvC9c4J8StNMh2AL/QjLZex4ePEp
	IFyLemv8yapYbRoZW2GwZBBNvjdfpNHYfLXEIZ09XbKz6Pkx3bGVzbRjeeCtie5llDzWsWhRWAF
	RC2o18YYxrTNg4IecwPCwc4H3MAh1RCZpY9QOgmScwSscI5blN9WrytOrsPSzlxUm1l89
X-Gm-Gg: AZFdTZeWzX2tlr+nfI0hqPhvLaUSF1vdcx/hVQ9Khqp7WAuHfP8gQmRtVPXap2kxX3V
	nJnWxJuDwORQq9BE9NsrMFZL3bIHtbLxTvrQqAa5nWYSWC3/d8uRN9lRduHofvN+n3EIVqXnxZG
	+5oc8Qw5gVj4EywSjP9SzLHVUnXRQqBP+/ENluLkxIY6xjTuGWo3zF3W1q78WeN6Mg8tVz03UI5
	e1CHcMo2doifN07V26vnU4DwW+WWx8uCoMlOxoaPKCOORFaJAjyhUN5xtahcsKQlJf7cv/1oJzh
	bPF8OS1yyBklP98Y54pEEBNoTBgFDDH0shMyR398sTuKnYGHAw9LOSIgW1MrfmqTwDRp72YooEm
	yznQgCJaFOhfrcVtPs86EgkS9XpjKl+an2mXN48iooszESOIczt/amxuBvilDWr6ky9SaFQ==
X-Received: by 2002:a05:620a:8b8b:b0:949:5a32:af48 with SMTP id af79cd13be357-949ba96eaf6mr5902147385a.3.1796226927534;
        Wed, 02 Dec 2026 07:55:27 -0800 (PST)
X-Received: by 2002:a05:620a:8b8b:b0:949:5a32:af48 with SMTP id af79cd13be357-949ba96eaf6mr5902141885a.3.1796226926870;
        Wed, 02 Dec 2026 07:55:26 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc73d3sm1353725466b.64.2026.12.02.07.55.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 07:55:26 -0800 (PST)
Message-ID: <ac53ff36-1a22-4e2b-bd5a-9478eba57628@oss.qualcomm.com>
Date: Wed, 2 Dec 2026 16:55:24 +0100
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
Subject: Re: [PATCH 1/2] arm64: dts: qcom: lemans: Add graph port placeholders
 for USB Type-C muxing
To: Akash Kumar <akash.kumar@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
References: <20261119181349.2017404-1-akash.kumar@oss.qualcomm.com>
 <20261119181349.2017404-2-akash.kumar@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261119181349.2017404-2-akash.kumar@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: u_x01-Nhgm0XhuSrszs86WxMZH0AXXpE
X-Proofpoint-ORIG-GUID: u_x01-Nhgm0XhuSrszs86WxMZH0AXXpE
X-Authority-Analysis: v=2.4 cv=EYBd0/mC c=1 sm=1 tr=0 ts=6b103f70 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=455xNs2XuH0_5goC6MwA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA2MyBTYWx0ZWRfX/leECuENgVwk
 TNIzSf2Podb1JLT3b/xFFjIub4lmeJDrS/BIq1Wsds/8YDB6LUOml3vMgVZC0rcBixp95N0Dvlp
 fQGVl7pSSVuCWa30JZj0SQmB9XJ3FLk=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA2MyBTYWx0ZWRfXzGlwuzLVkEaQ
 jTBx5KWLljWPxdID2Axuevkc82gpUQoSFeldxcjC+zq6i43lNSTJi8VLv/PievyfSB6Xk5Nehrw
 JL/Qzkuc9LJ5Jglnn6QJTcZT1acJVhbl/7mPpAyGppsL3F5wt1KSi7PqR+S4piP0Su2RjC9mzii
 hvJoj6IxnKJAkexfhhTCqJj8DGXn//VSUf/4DMrtvSiyBN+my8r3RVcx+fCA9AMzrE1hMAu70Km
 n1XoVyT+F/+k6i8et4xBJeXVJ6J7LNKwXZAtFzL0oZ7P/cCIdffs6C34AJxqA/Ft1IvWeVSRMxu
 likYD5zfY5VtI9FF1CzRlzdGywLB63q4NTB9g0VzGjoIntLoJMp1BnqW+cyQeR0foAKt9jZHnyS
 WfAe1VijrMVpkWGrlcptu5KQx8w1XdFp1ZV18cSDzY6Rtz5MUa8gC80wIMvEYt0ZVx8g67kijKv
 3nzD3WOX5wkW9N95eng==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 spamscore=0 adultscore=0 bulkscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020063

On 11/19/26 7:13 PM, Akash Kumar wrote:
> Add an OF graph "ports" node under usb_1 with HS and SS endpoint
> placeholders, and enable usb-role-switch, so board files can hook up
> a UCSI PD controller to drive Type-C role switching and SS/HS muxing.
> 
> Drop the fixed dr_mode = "host" override on usb_1 in the Draco SoM,
> since the port's mode will now be determined by the role switch
> instead of being pinned to host.
> 
> Signed-off-by: Akash Kumar <akash.kumar@oss.qualcomm.com>
> ---
>  .../arm64/boot/dts/qcom/lemans-draco-som.dtsi |  2 --
>  arch/arm64/boot/dts/qcom/lemans.dtsi          | 20 +++++++++++++++++++
>  2 files changed, 20 insertions(+), 2 deletions(-)
> 
> diff --git a/arch/arm64/boot/dts/qcom/lemans-draco-som.dtsi b/arch/arm64/boot/dts/qcom/lemans-draco-som.dtsi
> index 1001b6b81c31..6861cccabb2f 100644
> --- a/arch/arm64/boot/dts/qcom/lemans-draco-som.dtsi
> +++ b/arch/arm64/boot/dts/qcom/lemans-draco-som.dtsi

This is not even in the tree right now and should very much be
a separate change

Konrad
