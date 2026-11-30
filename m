Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796038671;
	b=Uuism65dpB8DAAgxzqTLPql2CCOQzW0kftgmZa66jYmzbL72h1PMI8YIppYZtl9qVvJK
	 PSDkK7RI9yPObrnVS1PbZVQmJNGzgnVpdvnZ+c+mYSyM5L9IaQ8oifW9O7cTm2nO3CTMz
	 G82KPxUrWAivdG0UHBb6nUlXDXifwJXcZNqG1WiWoXHU74Ru32qTpux6YIWVzH/WyAS+D
	 kOPExWNLvXGRysomhE9XZaR+vjNgvKTomRltfIOusk+9nDxbNv5uG433jVt0lRkplp5wm
	 hv9Cem71iNab+0GvAAL5ZxcXysd2kS6yj5/RfEr1bPpjQtAFXr1/RcboTCQVDqHS96Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796038671;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=B8ZX3LcckoNti9yzbOfkXOwRt5R+rBzTrK5YB1RBxT0=;
	b=m8OHVc+OpRf8OvXzoPGESqa8H/3OVvqFKS8DOFBluBeJd1EMtJbdY/c2N1l9iR7kWIAm
	 6gkZjr6xdoemcduLT1gEJiW1zx9DrsSvmnLVRo6SIYFRzMdICWH5L+Y1e7MtULCMniKll
	 hdAaJ0y3UTBctJ6OWER6+LNRvpm3ZM/LcqGY3eAUyF8rWAmVIUEa5imQwPRpcjtbLOFMw
	 8DwBlGOqVUTKY8sHecm3Q2ZdEEFyS/LYDIrW81vZqLE473b24IGbd9h9xrSd1SCn2BZt4
	 3LgkOmmXNxQjV2xN3RSsE0EsN/HERg9CZ2lnViYJdjAaFIDqrs3lWFMXaSqvYYkEdYQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=a19+Rx8K;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TPAVXBBG;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 232EF606A31C
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 11:37:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 232EF606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=a19+Rx8K;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TPAVXBBG
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU9UqHX2375740
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 11:37:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	B8ZX3LcckoNti9yzbOfkXOwRt5R+rBzTrK5YB1RBxT0=; b=a19+Rx8KRCnoZ5gQ
	6AHsOnhRi+0Az3e8/BmfXNv+lRAD8pT+pvX+W6MqgDNlAAly1eb8I9NHOf51koZl
	eJCOEknzIzKKkt+BoKLgpQLlp1OYciHp+fchvWSsoFmhsuUbSQXudIBjsGtDTbvq
	e6XiML+zz6gq4DfL8i7LsuRryKZ6KLddTph4oRWLdOi9HkUKtp513UFtBXcIjZHL
	LkkDcinbkBl7ZKH7VIeM/MPwy5yh+YrFwWVRxdryJkFdl3kz/a1cDPBgdUDkTihw
	xKwXz+TwI86T35Lt4v15vC6jLFyI9vP8v3hWs6UAvx59KE7SG3Yw+w+EqCSlcX5Q
	xQyCxA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j96c0rjt1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 11:37:50 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93edac5877bso132325585a.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 03:37:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796038670; x=1796643470; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B8ZX3LcckoNti9yzbOfkXOwRt5R+rBzTrK5YB1RBxT0=;
        b=TPAVXBBGn457LKydbIs2E7jVY1boRRzrI+J4AFkCUAPc351OEm3tJBw9MI3VMusM1K
         yXecnyAAfF3Co9OPLVnjXEr5oufHusLI1ivBQVIwlu5ipl8BPsJ/YxsFu9w9X2zqgwCL
         bFh9ctf8/5mo1HXm5W9Ojp8jujvyzRPzyR8jX6uu4TLWhRkwqWJJclAM7zT3/57FZfxy
         eXdeoI9zlr3Qy/2MgIJIDmM+3j/up5QSxJSxOkdGbzVtRDMSPaSoTA9CFhlxHsZEbw6U
         PCxl1XRIp+U/Gz7ZXzkWyUFFBeTol4IgTvc0PzD5PqSHRfXTDNJPoIRRFzK/EVwGHfbI
         dzcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796038670; x=1796643470;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B8ZX3LcckoNti9yzbOfkXOwRt5R+rBzTrK5YB1RBxT0=;
        b=HpCVj7TLudvvPZuAOBCfcey0m4dNmxynpjue+Ud8hieS6BmtlbiFBEWJkZaFIR+UWe
         hKGF5mjs6iF8G5cCI7Itiv13iMuzzmuMOdmBFbvg84EtShbgEG5pQ6Z/k+2FTr/b9Vm5
         cdrrkgt/qIWDaDKoAqdSCBWQBT14w7+24EBYooSDmFqblJcThCEa5SiaMJ3WeqAr2Qki
         fHu/AR6n4d3uVsbDRXdecLD/66ube9XiMYnXUrvjQMqEN6YvZMu6Sz8B+Jn4lJZ/Qswf
         jrMcIVwGcNWOF5TajYavNPby4G0MQeOmKdrS+YvklOiUpL2UKXqh4Oeb0RQqtce8pSdV
         snQw==
X-Forwarded-Encrypted: i=1; AL+hErHO7ZyswxwCjL+5wHJNmFXfsYaa59IiJbvMGRuEu9H3+tayyjSpKWARMerCqjkaBiixjhd5c4tr9GH46qEu@vger.kernel.org
X-Gm-Message-State: APuU4Z+p86AuGIgI2HUabFJuZ8PQlm7S0xcY7GOC0fHOu2eKR7Q48pM+
	p32cOat5wxzWxYqRqjs6M7qChAkNpIT5TOMNJHntzeWs8mdE9rrRFRfKXXFs7uNLwX9sFwODvrH
	TaGN79j2Zns0fMl1m96cZo61OEPYv4mQy7sPMcSbDua5KfOXCayf0I9FwiXUZQ5sGZCn8
X-Gm-Gg: AZFdTZdkBPRo1R7nr56gw1Fe/Oct76xgb8JcxyrCbCgb2qcLaVAZm/8tuVjR9FhYPe1
	wOeUbeVg84HHLmTi7u2zZmpavYHy5hQhBR0Vy+fOhAtu9y2nZZ9+7yISyxzf4jaWK9BQRHG5som
	xsFwrvNIBsy0G3LPPkvH4JeC2UrFVD00HVtqamRrwkfJiY8OJci4hs4lmFtwx5/raJIi2ap7Fs9
	bYiWANS+9YD0Jn7he50MN5bkzxoqV4nieLjeuAvE3icHjDP6ZJaP8bBcKpSlc1av/Jj/3Bj4tMJ
	heAFxq9hYqzeo8A5LNCjxujSBs/7JaMHrxTPgIdZGM7J7/dAhA6l/OCEe/0eHCnn27cZyLI0t7r
	NcP0COg6MdEEegl4w+o38mrMr7+5x/qiSMVF6Y1DnSVchG/tFJo5VeFMxj/Ic1pZiXw74PE8=
X-Received: by 2002:a05:620a:5632:b0:949:a1be:c22a with SMTP id af79cd13be357-949ba9dfabamr5521104685a.3.1796038669624;
        Mon, 30 Nov 2026 03:37:49 -0800 (PST)
X-Received: by 2002:a05:620a:5632:b0:949:a1be:c22a with SMTP id af79cd13be357-949ba9dfabamr5521100685a.3.1796038669030;
        Mon, 30 Nov 2026 03:37:49 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51beef91efsm508622066b.14.2026.11.30.03.37.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 03:37:48 -0800 (PST)
Message-ID: <18365fe3-d442-43f4-847c-6b8a24ff1ebc@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 12:37:46 +0100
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
Subject: Re: [PATCH 2/2] arm64: dts: qcom: lemans-draco-evk: Wire up CYPD6129
 USB Type-C ports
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
 <20261119181349.2017404-3-akash.kumar@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261119181349.2017404-3-akash.kumar@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: fWWMxohZpu3kuxOmp24HsDq8GR-rrqOx
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA0NiBTYWx0ZWRfX5A5/sCRKUitK
 rN2+chnBZIULIv/iutT+/oWYKUoGcto9B857L2PDjYwEOpmkItUd9RVmuXqAhfbYDJkqQrMGaHY
 JHRZPZdNaZSdTomPJRatTXSoIjAYyqo=
X-Authority-Analysis: v=2.4 cv=OvnaWC/t c=1 sm=1 tr=0 ts=6b0d600e cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=AZDBgoECcVDTfTEhCL8A:9 a=QEXdDO2ut3YA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA0NiBTYWx0ZWRfX6bKk5eCU5GuV
 D3KBOrIAHoZiyPt/N8N3Fmp5BUtfPYn5zn9EGPXvJndOOBMDkLFC7+/EyUxB3m4eppq5Vep9a4V
 sWyCEAHAzQ3CK2XTMSsjsWIfM+l9Ltd8pW70fcp48B2LqcxZWFjo79wh3kJoJAMVPJGwRuEosjv
 MCre7bj041r6Fbiqh8rqtAV/H0YuVRI/ioOQc1+1Kax1P7mzEKdzmzn1dJN3/5cx9Ec92n/+5em
 l0Lnup4xdq6BCQyJgdhdiAPecV2bTUUk0oMTkFL8Ejtrq58mSLwLQGmQOiA5ZkJ1bJJzoeAUMAO
 bJxFfa1Hb7V3kJ38+U1POt3lKCNroyrz9vi6JPeF8UDDhfK4hYc7zDlsIbz9Vqiiz/pdyKBj+6V
 nYbIvM4PWgkNUyQUmhiKkPCdlb5oHF69xh6nGK/pj1lxF94bwo3hfKW8umqDW0f8tAJjFjUsaiA
 +CSOpVIBjtmN+VDStCQ==
X-Proofpoint-ORIG-GUID: fWWMxohZpu3kuxOmp24HsDq8GR-rrqOx
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_03,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 suspectscore=0
 lowpriorityscore=0 adultscore=0 impostorscore=0 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300046

On 11/19/26 7:13 PM, Akash Kumar wrote:
> Add the CYPD6129 UCSI PD controller, reached through a PCA9546 I2C
> mux on i2c11, for the two USB Type-C connectors on the Draco EVK
> carrier board. Hook up its OF graph connectors to the usb_1 HS/SS
> endpoints to drive Type-C role switching and SuperSpeed/HS muxing.
> 
> Signed-off-by: Akash Kumar <akash.kumar@oss.qualcomm.com>
> ---

This patch depends on another patch which depends on another patch..

What are we supposed to do with it?

Konrad
