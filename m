Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798607458;
	b=0r1b65IRyqeDru+Puv4ic/yNqpdLShDAhzyBypSmVi7JWPx7aRMDv5WxUeRaxJ9k/8Cm
	 Wr2k1ExwFZWPWHGbeuoily9nnKaWnqJ0J5M9qRRm6pfAwfEvRwFPJirHelvomWhnNUf49
	 0byH98xE35ofEHwAZCEKOpvQ7fP8ZgTMgqSdq08GXubJ9y5lxa0u5MqHGSX/wez/rVz4H
	 LsXYDLrcSQHEzSIoeCXFp9mn5p1ZZzUZ9f1kYEIbqAKyel9uNZ0thxUxILNtZu0H0t5Pr
	 5eFHwETHry7Q7clgS3Wbm0S4MMgSRdxx9MEqAxjnFe8NHBebTrHpNWij7U74+U24JrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798607458;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=hyOaW6aafvnZemf6NbpwE1M/HXhfJY0p8AVfsCGnAI8=;
	b=dWjdzeoBp2rCktTskn6Y8iX+kdunZWvUehV8slgyeoWDxdHqYc57KjO0m0bocOlixCp5
	 Wf+hYZloYVsS1gXZBFAvVhk8S5BW/dGv+BiZxw9UEcwOrLEjuUigbjQEB1SzxvK63rBzC
	 5H3gqWpWKNmmhqAWNMEgM/BfDOTL3GjUPR6RKDJipxl/dAIUiX0VWVkJhAA4wyAQ1wW5K
	 xXIPi+rLf9gLw7X6s8J0ELslWTJUALD0nx0aRPLPOTMueXzYh2X4Va9zSraxkhSKXKv4T
	 Cd5uDXSAjx6iNsZO9bQDlTEGs5nklLCBRiKd+cyOjNcscs2u0d6yWT5bDw9rCvjFY1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hiiTZXYV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DKmdzt3W;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4594E606A31F
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 05:10:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4594E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hiiTZXYV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DKmdzt3W
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTNbtMY1367832
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 05:10:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=hyOaW6aafvnZemf6NbpwE1M/
	HXhfJY0p8AVfsCGnAI8=; b=hiiTZXYVotm73r1vlGVyxBLQKyavgWiqMRL5WhWi
	Rkq7YC2YsNUx+0ExbsrI6KZM/WXMLfW/iyYo1W0HCoyYtfgfyNts8Rn8YB/puFav
	OVT8Go94n4wVlOmWLdKd+diyjiyQuVs7J+ceE1mOUkN8xB96nZ9Frhwa47YBDzMP
	tdN8se3hHsnmZPzjsvVgjs2QYuEXt2Sz8Sd7GgZ+sY8HcDal9oxp6mbu7J+t+V0D
	s368m53J0ak0N9dg74RjchZkqiuJX3xdXo3c7Lvzc3NGbdgjXel9sO+fRmJyWMTx
	gEjZj5eZlMZTLLBeLH7VXnP85iW300Grh0AVdMINB9ai9g==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvf89j2y8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 30 Dec 2026 05:10:57 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3bbfd324fd9so4804302a91.1
        for <linux-arm-msm@vger.kernel.org>; Tue, 29 Dec 2026 21:10:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798607456; x=1799212256; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=hyOaW6aafvnZemf6NbpwE1M/HXhfJY0p8AVfsCGnAI8=;
        b=DKmdzt3W3bKXfZAh0pX73YDqj6dsIi87uuTNU3AFLCxiY1h22cDTQzMVayB425mcGc
         ewhO9Ir/HnqXDEBA48nCxgernqhEV4fWYo1Y4mAUnta1Y4VzlnZDmaWIe3kRX7P9pYk5
         Eg+6QCA6HIqX4/KzW8z9VhXPZxMAf7Tp/SmnBHAyi5ZiAjX+UdLSQST2maZTUc7pYWDz
         WXVh67Ew5aW8g3qxm+vU/lX/aQnLTFB3hPDmTiYHSMErb6qN2fpo7swza5gGRtlCOTDz
         l1XS0V1EBd2ftDSzt+/VJGFN+E+MCR88JsurhgGzyTYpqQNdCSuGhKsCeCYlO1JLEPij
         Yd9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798607456; x=1799212256;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hyOaW6aafvnZemf6NbpwE1M/HXhfJY0p8AVfsCGnAI8=;
        b=qPkqidYxjrMVePrEE1Kdhxaj55Gs0AeHkgV50lT059K5sFQB7ZDmcrVNl9r9zCHElr
         BlyRVqUmuf1hAWgY0dSjkgEsKbNkttwVGBD1tvrQOwEjWt89YUrDNOg8xM7+nHcNGKDI
         CoMIdRT436tcYMRImJGvjw1+CoVw80oJgrKJC1VhVUCVCwvwKK+NNtzZz4N+KDTEFRjA
         Rn7jzbEUCRT/docicLG3QGth7Uwi0189OEVMJJ7v85OCmUXypcVlYn+1ruG3MhEg3Pwp
         Fq4wYwqh7eARijdNesWXAsb/+h+hr3yHlt/agQSQOl9I+k25HfFXcB/p5/lu04aqGVZA
         j8YA==
X-Forwarded-Encrypted: i=1; AL+hErEPRfRjr2F/uYIwoHA6K8LDWt/etKAidfKQNcD6OzZW03ch3Nr/XFuzf5SVGJYC6rfTeseai1P7IsuZIASm@vger.kernel.org
X-Gm-Message-State: AB4q+uE78pokbXiUTN3f8lDr8NDwY+7FVr005lj48UVamq6mbd04J/7H
	8puRukMs4SG2dy+IkwOxHE1ezAbbxgQvxcbGooFKNeZvKJ4MIoB5hX0y0+OnNWlvqS2Nokpw1W+
	AI9/BfVfPk9DkhGyY46O2T3DgHSh9Dq6korF31o53eUc23jboVCHFoJ5shklIVl76Y7wY
X-Gm-Gg: AZFdTZdkjoiarv9dzkXxto9MGpnGTbhqAmRbTT61KW/dyp4D4HP9z95FfRFUrjXTgtQ
	SBAqtLhbPD9KqNFL9/iCbu0iCCmxBswIylTnVQwC6MMPAqbIS8RrD5VK3FCcts3Uqpaln87TKgv
	o8t5EoxlWSuHBgiLH/o/o4VCNnep5+xL7YsW1ns+stlBmaeXQxy6nSXZjEGBd4EnFh/od3oVk4d
	J90Ji8nRwNF/Xjr/obgysO5uc+3R+0VddEtQZ8U6v4TtTdxNZ9WQjPJzM4DiDYyujsLn2JHaedX
	qb0LzY7doLLcw6HweoCLZsReywjvGzFargKsw61I54DBJSSLr8PL1MIN6Yfi/iLC1+k5EgaidF7
	4Fes8sspLDMa5va5FJHoSakivAmSH+/MQkvYyd0VNfBYT+NyO1j8s3/X5vKLClC4bdNJkD1DuKr
	jRFodXoCexDQ==
X-Received: by 2002:a17:90b:35cc:b0:3b9:7d93:16b9 with SMTP id 98e67ed59e1d1-3bbbb49a178mr19460042a91.45.1798607456038;
        Tue, 29 Dec 2026 21:10:56 -0800 (PST)
X-Received: by 2002:a17:90b:35cc:b0:3b9:7d93:16b9 with SMTP id 98e67ed59e1d1-3bbbb49a178mr19460022a91.45.1798607455499;
        Tue, 29 Dec 2026 21:10:55 -0800 (PST)
Received: from hu-raryan-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd376a0c2sm41042283a91.13.2026.12.29.21.10.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 21:10:55 -0800 (PST)
Date: Wed, 30 Dec 2026 10:40:49 +0530
From: Raj Aryan <raj.aryan@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org,
        Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>,
        Rakesh Kota <rakesh.kota@oss.qualcomm.com>,
        Raj Aryan <raj.aryan@oss.qualcomm.com>
Subject: Re: [PATCH] arm64: dts: qcom: Add PM4125 charger node and shikra HS
 phy bridge
Message-ID: <azSSWU+CdmsuetNd@hu-raryan-hyd.qualcomm.com>
References: <20261126-smblite-dt-v1-1-0f4f4401db3b@oss.qualcomm.com>
 <3ff3cc25-dee1-4283-9789-788bb387e395@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <3ff3cc25-dee1-4283-9789-788bb387e395@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAyMCBTYWx0ZWRfX3fdom4WmjCuL
 x4ZuR3GsHehFHYDs0x7fMRr5v3xFnUw6ogkiU+KUAx8ODRfOTDc86YiwRwhenjO2JFamCMrl0qu
 lOo+XOrO1/jQy8rY4PgJq/ZiBSx2MqaQfW69QU8+2vqRYtLUtnSZL5eEFyaZnr79Xfh2U9CB+jq
 3CFUKdyGKI13oiEgGgoD6aXPGc61OcsDGB3yU2gqf0+9zGDVUspNV7VHHU/eHTvXWVMHgeFSMMx
 aerN3J4y1fc/g3Z220/c/hp9HgYO/rZ2F4ItPndScRcmDWrDx/Gqs/yW1S4bO5lLeWKTOOhsl5Y
 bM1aacb+gaFG6N18iSb4bUy1CFjAmohXSPYBF0I9vtO6lOORFfssZCSDEKIe0IZPeVFLMXrQNbj
 KqnZfp932vqK9u7ifh5q1mM4n3OY4TSus6oOOT6ALoghzKUnoohYz7RbNUEKLlsk7PXkRdrV19D
 d3UniJ2pMW8/aMbnORw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAyMCBTYWx0ZWRfX5F/jc2aGc2VG
 vIlOgTsmUuEp2J9JPU4QPwBUHBsK9iQas5B/4suocWgpkdDenyeGt1tzfVfHBUC9+BEORDjTEt8
 hfcGqUcQgL5/dog6CIUtmU6E+4mtHHw=
X-Proofpoint-GUID: rnfWGn1UCVgEehCauMjcKi3HoTfoCjUt
X-Proofpoint-ORIG-GUID: rnfWGn1UCVgEehCauMjcKi3HoTfoCjUt
X-Authority-Analysis: v=2.4 cv=LPzz05W9 c=1 sm=1 tr=0 ts=6b349261 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=pzrhpDlnpKhxDaXGNOkA:9 a=CjuIK1q_8ugA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_06,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 bulkscore=0 adultscore=0
 malwarescore=0 lowpriorityscore=0 spamscore=0 impostorscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612300020

On Wed, Dec 09, 2026 at 05:20:43PM +0100, Konrad Dybcio wrote:
> On 11/26/26 12:05 PM, Raj Aryan wrote:
> > PM4125 integrates an SMBLite switch-mode battery charger. Add its
> > charger node to the PM4125 device tree and enable it on the Shikra
> > CQM SOM.
> > 
> > Shikra's primary HS phy endpoint was wired directly to the dwc3
> > controller, leaving no place to switch the USB role at runtime.
> > Route it through an intermediate connector/controller port pair and
> > mark the phy usb-role-switch capable, needed by the upcoming QUSB2
> > charger-detection work.
> 
> The 'and' in the commit title shows a good boundary to split
> these patches on
>

ACK.

> 
> > 
> > Signed-off-by: Raj Aryan <raj.aryan@oss.qualcomm.com>
> > Signed-off-by: Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>
> > Signed-off-by: Rakesh Kota <rakesh.kota@oss.qualcomm.com>
> > ---
> > This DT patch require driver and binding changes for SMBLite extension
> > and charger type detection to work which are already posted.
> > - Depends-on:
> >   https://lore.kernel.org/all/20261126-smblite-charger-for-pm4125-v2-0-20656509518b@oss.qualcomm.com/
> > - Depends-on:
> >   https://lore.kernel.org/all/20261111-shikra-qusb2-charger-det-v1-0-5a9d919c66b5@oss.qualcomm.com/
> > ---
> 
> You can get the PM4125 charger node in without having to wait for
> the PHY patch. I'd actually prefer if you sent the PM4125 change
> in a series together with the charger driver.
> 
> Konrad

ACK. I will send the PM4125 DT change along with charger driver.

Thanks & Regards
Raj Aryan
