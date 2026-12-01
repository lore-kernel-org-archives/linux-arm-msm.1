Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796135904;
	b=I365HX2FJkGu3ChhjNGZrG8Iiuh4jOX0CwlL5betYIsKrhfM847JtMEMdmRYSCj1n1hj
	 YnXhjX/UWX8Cabx0Fzr7h/xpvaBkm3pCVXKetTKFthAwkod70oMNE/QgYXaaE3rPzhUkn
	 6qeW0ZXtItryfA6xoCqd6mxs5D5+j2aiWQrPv/nWB96i2Fib7oNzmOLI4p6G6ceQCIu0B
	 MF+aGgaK6MFbkbW4wx4DKM75wnjgn/4rSohZKCy16Yiqd0ta1E/nWSxOSfn4gdMXAjFXb
	 9Gw0ogx/mSgyRm5tATVJVxh4AnuEoHxt7uj13uzpZbtflBmJn+m3L59pxq7dbjVnddw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796135904;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=uTTP5igPD7NBIGvqmev/f9Oyf7XNfej/2bKEg7cGT1I=;
	b=RsQQqILA/qX8qlUenTtcAzC/IOhgwHovpVB2ijyy28R/Jm5JmPzaEaTa0UclZPSw8qTs
	 Qxoq5CleCKQYastbguCTrU1Bo5q6270YxQYpUqomazhAjaW2/5s1Kut4DhVSNXY6k83x1
	 sOgJdGPv1SYLGuaMpzDFbOgJUXzo4wbi7HOOZgFTxEP1RioiqPbDJuscbUisJi0gwWjIk
	 TQXyRUpbv0ll2SolvB6HB6WiNpoAUzNjOF46Yw7TR8mOT80EqqJPVSNzglxnzoEcfqhJ9
	 6StgeU73EIX6bqRyXG7hIrnpX5STySULxT2RhRa54H1fejsifa4I0/+P4ve/2KA5ldw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YjA8osEf;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZIOZ8pss;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6B4D606A320
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 14:38:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6B4D606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YjA8osEf;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZIOZ8pss
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1D3cgO3377632
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 14:38:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	uTTP5igPD7NBIGvqmev/f9Oyf7XNfej/2bKEg7cGT1I=; b=YjA8osEfkaaOlqmV
	RfkuIYRmuRXQGaCFUbWhrO2uivrDgF4SOluWWNAz1jrLSGBlRnRARzaWrjIScHH5
	jMewUVCSUqFFzGc1d3YvTWenDe3n38d6B9qka1tWkcNkMrvbvU0LkDaUC5gZC0SE
	lhWLe48mLJ7Z3NInHP2O4njdqgWYIMAgbN/yENfqQlEUhKKfAd2UJYrOyvnSq74l
	/FK5YEqluo1h5ygxNgiHJxCX2orZNIyLUB4J5hZl/tgotEVGNhwIrG24gH6EcxKP
	2EolPlOfI3WCtaaA8GWGn7XEbmQnw/8yBLBydTtkZ+3cK0JzZCEzUm8ILwRp4yE2
	ZmpBeg==
Received: from mail-oi1-f200.google.com (mail-oi1-f200.google.com [209.85.167.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9ta1hkp2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 14:38:22 +0000 (GMT)
Received: by mail-oi1-f200.google.com with SMTP id 5614622812f47-573397e421bso1917255b6e.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 06:38:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796135902; x=1796740702; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uTTP5igPD7NBIGvqmev/f9Oyf7XNfej/2bKEg7cGT1I=;
        b=ZIOZ8psss76NKQe8xY7m1SSlQLLBxrK+du1Gm8IefK2axITOjwEinoHtuZ8jxk+iii
         ah8GDEc6O3R/7fwXzhNzHg7t1PyEKyQ9DCFXmXNheBKILsoCErqUE3NEbEQdaMVKvV/W
         BuiM8RTM1HCCi+LyFcYTyYO1y5TlhTOr6Vq4PC0HIktC7LHIdiPgteDg0rjBdZhqKX3l
         xU00oPdpsDTkTwfNBASJ8Hrl3roXY4em3SrKmmJ285JGvrfpL1cyxegUQn/qtbA+idFf
         rxQSmAQsVnlsUJirY0v3kU8j11YlbmVJWwhZL/nEwZP29UolFDzVbhZHt+UihtaOtuvP
         xaCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796135902; x=1796740702;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uTTP5igPD7NBIGvqmev/f9Oyf7XNfej/2bKEg7cGT1I=;
        b=1P8WTamR8ZaLP0SLfx3jwYStRKF5uPcSM55Zznnfc6VMWwkMhJdYT7IlsYPSusABqt
         1IOWrEHLh5IejCmMAtWvUvygZf40Wxyqc8T+vM8zgMtjE/fgI6uUTM/BSCn3wIZRg55K
         XWhDauhnei7fgyvPzqPwMtg0WDralcdxq8KLgMIXNcOupde1qccl1+StR0B+LAEdZkRy
         GVFHRcd5knA84xRM3LfIVh580i4YikdZUDb+E68n4EFadbvx3v6f09X60Bnvz17gqQPk
         fq2qhj8JkXao05kyLlzvB8jd0lbCa+odm1a5yDTdJEhU1S7eSRC6lNu++HhTm4/SWSwZ
         gM5A==
X-Forwarded-Encrypted: i=1; AL+hErHfii7ePEhUCkYc47rS1H6WbHyY+7cd0gYJSkmp6lxN20EHVucszbgbuAtCL7r0A8rXH177/f1Ilr7pHG4E@vger.kernel.org
X-Gm-Message-State: APuU4Z8hlHCy+EjME89mGyI4dk9gA3X80MZ1GvUvyPjLLYjLrqwabOUy
	bWJiOQx8cSO0g646lef6YQiS3VI9DMjyPq4eL29fGsYTlZiPmegD82EF8Yo3+yBULBrywLmlI99
	HL/SBS0Gu5dNRteqAmYpXaa9BEkAWRqUZWXIDU2H7LNyNlCWTmQHjCE2J/1fZrQYRXGBb
X-Gm-Gg: AZFdTZcYw9SVfKSQiF+X5pibRCUWRGMKjA5lYHAM71O3lwy1P6ZFS3Fx6CDNsiRIHAH
	FtM2LqSlRmPGVWlyYDyvZHWz4yNlHW4vUoM60V3+wZo5zYYwtai4KhVeB50ghap/q6qefXhQNtS
	T+TltK5GleAazM71RDHwBJ+ZarqzSc4LzMrKTx9659P0XfvY04w3hPtrJm5JCetvxJ6GyubUZfz
	QmX4WETymuEg4SehqTQE+7RfBYjm/9bvIH10HdOC+pd1Ef+epXAYcw0Jipu7CXflcsE3Ogujle6
	9ecx90dbSNWXQUfQIcSM0xOwyRcBM4417JQlWBg+nGvI/zDjrzSr+jT9S9DY/qUQzY6EgiCJcqb
	LxPhJu6/uxf52jGa9G0REQcZAzKQWa/0LvufBC8VBls+pH2vNk+4MkWUW4AL0QnbECimYtQ==
X-Received: by 2002:a05:6808:1991:b0:4b5:7880:14ef with SMTP id 5614622812f47-57a0bb52760mr55771933b6e.6.1796135901746;
        Tue, 01 Dec 2026 06:38:21 -0800 (PST)
X-Received: by 2002:a05:6808:1991:b0:4b5:7880:14ef with SMTP id 5614622812f47-57a0bb52760mr55771891b6e.6.1796135901311;
        Tue, 01 Dec 2026 06:38:21 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6ba370cc257sm14579419a12.13.2026.12.01.06.38.17
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 01 Dec 2026 06:38:19 -0800 (PST)
Message-ID: <538a0292-2475-4196-9994-91c56c9c4fab@oss.qualcomm.com>
Date: Tue, 1 Dec 2026 15:38:17 +0100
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
Subject: Re: [PATCH] arm64: dts: qcom: sm8650: Fix swapped CSI*PHY &
 CSI*PHYTIMER clocks
To: Luca Weiss <luca.weiss@fairphone.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Cc: ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org
References: <20261201-sm8650-camss-clocks-v1-1-23004083a876@fairphone.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201-sm8650-camss-clocks-v1-1-23004083a876@fairphone.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: XDXm2sg2XvWs3_oEkVuXhO2H5WSvg8OJ
X-Authority-Analysis: v=2.4 cv=SpkFe/O0 c=1 sm=1 tr=0 ts=6b0edbde cx=c_pps
 a=AKZTfHrQPB8q3CcvmcIuDA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=6H0WHjuAAAAA:8 a=EUspDBNiAAAA:8 a=0w4e5_f6ADIoa3HIgFEA:9 a=QEXdDO2ut3YA:10
 a=pF_qn-MSjDawc0seGVz6:22 a=Soq9LBFxuPC4vsCAQt-j:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1OCBTYWx0ZWRfXyHA9+dXw4YWR
 rR0Os+1mNRKCax1fBszrU/HS+9SJj8H0NUH7UrcebdSWS7P2jKvqZq6lJQomeK1maVjUK6D2TFr
 9w1kh2rQLVVoM0pXIPDXkaWWGVSLvlc=
X-Proofpoint-GUID: XDXm2sg2XvWs3_oEkVuXhO2H5WSvg8OJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1OCBTYWx0ZWRfX/aIC3V9uvDa/
 25Xeysc9gx4KceIHzepD3By94AEb4AFwssOY6+MXaJEMtIysAledH9DGXt8p/HBH8/b9SPni6tV
 etmUPkygZ9oQTQ2m0EVcnUMXuIwqOdUkEFrujy/cY3ri1NaH7Kof68+JtqA6rIwC7Ql4C7tRNqd
 a8zVbuKa/GsR1fgBlC3Ygv1WvpRN1QoJvFC2Xznfniaacm6otxbGXKRDzF+PswfcIGDL0N1b63N
 L5e9J/1bKonCwuug7UhkdGU4R2CJmiVMg+NFb6msuHXraNRaZUSGXHgwU/OYQJFR7tCzBXgO8FP
 o+K12+SKv3sdO6LopYJP9wG6YyDpJT2Yi2MDswDsi0VLyJ0xgobCCKmIOpPqD0DCvQWEpZZCdO0
 au6ljVgLTH201LT3Fewr5sHqoFWzqBDCHa7TMK+aBZ6GicvjY43i6+aubwsGadYZ5mOiXxMcIxF
 AYU3v55QkteZouY6yww==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 impostorscore=0 spamscore=0
 phishscore=0 adultscore=0 clxscore=1015 priorityscore=1501 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010058

On 12/1/26 12:09 PM, Luca Weiss wrote:
> While CSI PHY 0 uses CSIPHY0_CLK for "csiphy0" and CSI0PHYTIMER_CLK for
> "csiphy0_timer", the CSI PHYs 1-5 have those swapped around.
> 
> Fix this situation by swapping the clocks around to match.
> 
> Found by manual code review. Since in the current camss driver both
> clocks get the same rate set, I don't expect any changes in behavior.
> 
> Fixes: e8560ac937d9 ("arm64: dts: qcom: sm8650: Add CAMSS device tree node")
> Signed-off-by: Luca Weiss <luca.weiss@fairphone.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
