Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797835515;
	b=cDDVTEpzu5vZBm7+1HW2vSXmlT3TXGk0v4tzoEXAR1dv9txKvPuXRbhMBmR+y3xsMrfk
	 P2IDHMAsBf6J4hQpxRKCWxZDs58co/m/y/Rz64EgQXfDx+LyWAfBZZHTLhoEevVGAFN9l
	 jiJtZYrI+CK+WWHwKOmyQVArE0ItscJYMJdsV8Wykh4TcFAypJqIeckDangdEHiIn0tBp
	 yRqqlj5qdRNbFUiZP/dMdqYWs9Jpco96yV0Be/v82aUYZac+LcIDKFrpdk9X53BsH/cCX
	 eHsY8+R/B4qg2okuJeNsnD3qDKFwADXF0maWB2MT44VpwMZamXOi8mvNPk+AHEV1SHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797835515;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=yQvHEzUIq3F/7a3QE8eRq8ZFK51VI2psjtC6imdLld4=;
	b=0KzunQs/kFprRBfGNZ/S4/B88FLy0XTcG2eIOkInjXUh2dqYwIhMbXDNDIP/O/os2iR7
	 4XQW9Jd+QT4i0BrEKNbj0VFBE89hoD04B0OepBBy3r8RAnyDbDtNvMq1Rbr12Bdsc2sFJ
	 QR7FQJ/L0ngLpNaO+qJiXt7lcuuVESOrasCf1cSbHOIGqgEaL9D32qtya0OtuVUzPN8Vm
	 4ynSVEGFUH1KP6/DfmX+os/FdXOhhT4dvZo042vnP+mZh6uGFUlG4SX1NSNLWMHRIE5Dq
	 B/wlXm9r0cFbBZC8kd1gZb9KlxmO6xMXEdPdRXortopuIfcsBCYCRVEqzmMUchFyYjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HS2XdzG8;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LeSLqkyq;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18B04606A31A
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 06:45:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18B04606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HS2XdzG8;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LeSLqkyq
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL6hQXx2269137
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 06:45:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=yQvHEzUIq3F/7a3QE8eRq8ZF
	K51VI2psjtC6imdLld4=; b=HS2XdzG8M2MBt/DK+94x/BpsuSDSy0A6nuYyK67s
	FmpQXhJQ/9XI+xb6CqNTjdaIMBdOK4MrztthmP39ADTyTwNu4m2NOUCblMQNCN4T
	fL49r4hhZBmvRpIxocid6OHcW39tn/pbsZ16rxniEueoF858ZNUaXwYRsMR8raS1
	Wn1AG/VM4hWEuNqmGmTuJMAbHjryS2vBCVHtFeahJPohvDYWLUa9UnWnG/buEo1p
	7EKo1pknyGR9p4wDGSbIQAXi8Szs6FoEXF9hzK4HIw7w0FVgNUepgWxgVKJ1nuoS
	PYro/UaMqu9ptKQKUN4v0axP8fuZff1O11ii6eo0W1eA+Q==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy3jr05p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 06:45:13 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38aad61c18cso4823976eec.0
        for <linux-arm-msm@vger.kernel.org>; Sun, 20 Dec 2026 22:45:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797835513; x=1798440313; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yQvHEzUIq3F/7a3QE8eRq8ZFK51VI2psjtC6imdLld4=;
        b=LeSLqkyqHCF7o6CQ698xYIEUYlfObvoHMeAMMLYIThjdM+mpYrNj8HcGirF+OHV+vL
         MxOEBr6mx+6o6AnaYTb+7B+BrZsApdZ6oj9sUFaFlSH5efaRIegROFL2WyLL55jiwCuu
         O0in+tii/U4NOQ6gWQgfJ0cVT4gw1bQieIq0M5nQh+6Zf+9fdI9HQTKk+6XpsV+2MqCl
         MUv8FfyFQ/iPQEj5CXgavF8G1z6ff7PesQu6N7xmY29tfhI9kMHVjUuVSS/XItg2GAJr
         YhQ6cy6o9KFxwPvpabfGPzi4hfhaUFIrtf9tRXrPVhsP4SbzVGez2BzY0I17iK9X1YZC
         CbvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797835513; x=1798440313;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yQvHEzUIq3F/7a3QE8eRq8ZFK51VI2psjtC6imdLld4=;
        b=jXFJjTgI7URs9Nt89wtNXviqetGCwUw9HTCFC+cPDtHc3hl35rCTeeaXvqrZtpBi5M
         UVypO64M6l5Nofe44hSVE5oZv0iW2CAoRfN+uchosksbztCL7puSEh3bNhA4rTI6W0lP
         T5qdHSVqxuMcVop7SX01D43EfQN8Rr798dbaGxzcZ0esfAUt+HXmN2U+ew/8uQ/+o44H
         kQ5s3IyItnUuFs0KrJ0jrQTnxcd2Vx2RwBudz1Te53vQmPpCo5gG4/vFFQw/CqLLtduA
         1lWkSQOIlnUnb0TYeT7Wgyc9GRbtjQbl7/6jyNiE50ITfGccthjw07YDaA/Khvt/8nDR
         oasg==
X-Forwarded-Encrypted: i=1; AL+hErGz9jg7SSfS9G66KJOEerxptJ58BhAbBSiY36LcVAp4L0a24C/9K1dg0caeCRyQToAQkbBbOSR6pRoWdy/g@vger.kernel.org
X-Gm-Message-State: AB4q+uGofWohwrjlSBTJAiKvCuI67M3lqbW/2v8x6OtPd2jU2xU3xtma
	POq/XloFvP9vQMA/ZvMbBZAOhLC/1fpFNIk4pejBWm0C0T4TkH0aBTgK9XGcP2dB021x6zGwLpx
	ElNPEc4E/FUs2kaYIC+qdWbuG8o2IEkkmMLt2sWu8JRLXQ5lXEvi6TcDwEWuPWl5NSBNR
X-Gm-Gg: AZFdTZfErYTNJxjd7H16sGJD+r/Wn4iA4RSNY+uIhUlfsu8QkrRkxy9nDihKMAEqNSy
	ge2SZTZIj0NsX6ieIrSZnXIIpUMpkCGRXTGXW1ajKK5Y9tamzZ4HgWcFtdW5ltcyYNyNuYM9ySq
	7nGmO8uHZNv5CSxMoYUOtBcxXm9XDYbxQziJy8dAv7OcxCGB8ABN+0gb1Z/jhOTpRghntJU8xN2
	93E0jxov54BMmJxhPmVscmEcIQYFZsfsQ7SnVS1Ac9A/KJjnU6bnhQ3w3i2CYXMXBzWS3XK+X6j
	1GskXTFXBHcoaog2wWAiFwrH4iFfzmUgxGmkKOm5R6Npcs8tvHYoNimuPI13E/cVDGYUXahT7NQ
	DRTNyRoQ0HFedf2I3nL9WCc2ziPq5h2IHYnoRDxWZkVcsfvi3aN9cZYvP33l/rBIG1J9tVEijrj
	dsVqlzCvCIgAV6LOILN2dR3kbcfDtPa6e6YtQSeG3fNGj2bMA1sRYMrLjgf2Iz+77LerYo6BB2F
	N2tLxp7o1omgmEe1Q==
X-Received: by 2002:a05:7300:a14b:b0:38a:7059:7c67 with SMTP id 5a478bee46e88-38a9a371586mr8671178eec.12.1797835512596;
        Sun, 20 Dec 2026 22:45:12 -0800 (PST)
X-Received: by 2002:a05:7300:a14b:b0:38a:7059:7c67 with SMTP id 5a478bee46e88-38a9a371586mr8671137eec.12.1797835512049;
        Sun, 20 Dec 2026 22:45:12 -0800 (PST)
Received: from hu-varada-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3c3413sm22056449eec.29.2026.12.20.22.45.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:45:11 -0800 (PST)
Date: Mon, 21 Dec 2026 12:15:03 +0530
From: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Georgi Djakov <djakov@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-pm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-clk@vger.kernel.org
Subject: Re: [PATCH v3 1/3] dt-bindings: interconnect: Add Qualcomm ipq5210
 support
Message-ID: <ayjK76ZtMwgucFu0@hu-varada-blr.qualcomm.com>
References: <20261219-icc-v3-0-4ec48fa6559b@oss.qualcomm.com>
 <20261219-icc-v3-1-4ec48fa6559b@oss.qualcomm.com>
 <20261220-curvy-meek-oriole-bcc63a@quoll>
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
In-Reply-To: <20261220-curvy-meek-oriole-bcc63a@quoll>
X-Proofpoint-GUID: nXAT8Jbfl-9Cflc-Y52zQpn3zesHH3Xg
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxOCBTYWx0ZWRfXyI1Yw1knz5na
 nhBP4q7tDpUafP9Zc4vFz8dUO/gipx7ZdZ0nfD2h2a+bU0piHsG2yrpwXhtnm5cPHa7JdFdHs8f
 7gaavSZYhw7Px70izH7hAwkmzgN8r0g=
X-Authority-Analysis: v=2.4 cv=PuoG/AM3 c=1 sm=1 tr=0 ts=6b28caf9 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=G-MnNO0j6CHifb_yWe8A:9 a=CjuIK1q_8ugA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-ORIG-GUID: nXAT8Jbfl-9Cflc-Y52zQpn3zesHH3Xg
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxOCBTYWx0ZWRfX9njs8js7dzHJ
 O1XO+LLopOQY/o4K0cYK8ZQEGa+EnqC5JKJSac3+xiWLRwhvuBC19ZJdZLXBE/mY7rgfKB6Bwl7
 h6YxyRxTGjwEfQdIpsD0e6c0sWYlqU91NxlePsES2YwxxGHvs74yP4yf+nM72Z2pq5X38g+LMqt
 JG6DAcebHon4mu5VOxX5QW9zikL84q4sOsl8q5VVsaLD50cFqUdf1R1eOVjvQX6Tt7eCzTNR/Wi
 6hKHJayhRJsHlNipdy9UK5ZHmHCb3TeoVJfhg40a4zuV/RX+RQsV3kiU1ftnbeSZPS3b88LZNAd
 CrOWbabZMRymlQ8mGlpTbZvrcwjFaIh9QWXPww2A8Wkn1X4PDYG6XRoew/o26kHUfmlasrEGl9G
 cbeyICDaN9X6YY69cuMeOnrn9ZdZg2kp0KUlwuRdOLHsAMc/spriU56BGxZaKRbOuRH3yy/1OWj
 g1VG23CeBDLH5HSLgzw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 impostorscore=0 phishscore=0 spamscore=0
 malwarescore=0 suspectscore=0 priorityscore=1501 lowpriorityscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612210018

On Sun, Dec 20, 2026 at 07:56:43PM +0100, Krzysztof Kozlowski wrote:
> On Sat, Dec 19, 2026 at 09:46:33AM +0530, Varadarajan Narayanan wrote:
> > Add master/slave ids for Qualcomm ipq5210 Network-On-Chip
> > interfaces. This will be used by the gcc-ipq5210 driver
> > for providing interconnect services using the icc-clk framework.
> >
> > Acked-by: Georgi Djakov <djakov@kernel.org>
> > Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
> > ---
> >  include/dt-bindings/interconnect/qcom,ipq5210.h | 11 +++++++++++
> >  1 file changed, 11 insertions(+)
> >
>
> <form letter>
> This is a friendly reminder during the review process.
>
> It looks like you received a tag and forgot to add it.

Apologies. Will post a new revision with the tags.

Thanks
Varada
