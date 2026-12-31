Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798716447;
	b=ISBR2bJrLcbW2JKVWI+vv8nhjhcIPU/TgW1VkhrMAZeh3qRK9WABtpp0hZ5703KjJ5rV
	 zjMq9vFDZMbMcFSchXHPBgp5zj7/DFb9GVNuEszrrs+i7WRsbQ0EJ5X7YXWT3FFFNgHYM
	 8bJLIwBK0RGi4pMpiHtDB9XoDR7VjL5yoJsnobsohwSgZLevFnJ8gqkz+MXDEutkzRxQk
	 oWFJQKzotE52KPackUYNrwzAvE0fJDw0SdU6uCPOC9Q6pb8d/ElN1yayDkxIG1xO0bzb1
	 pV4AMOL9dQXGkgm/37JQbo7IZxqfkhEkiCATUEbywqkm58HzB6hyMSEY9tXUaYv8CYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798716447;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=zNhqj9n1wmwbAvfb+ziN4jMsK3Fwi9pILNpOxJTin8s=;
	b=KzAI+yBATPIshf6EoIiCbvU0fQTG7YUCwMHhfV9JH86u61Mhpn5pF0f7PrgrsUYc0ZEG
	 2IKjJkvkEIMLvq/fq56Jy9HcOa3tilDK4UgGWsi0r/mKBeVeGeHd7uwB/iM57EW3W5hwC
	 bvxFr7PSQmU0/8KercR1n+WGow5B6rhx2G1ONi66vpdhO/8P/FCQWn9bWJUsOR9mLlucS
	 FOetJJREm2SNt7G2tJGajfXPtss9ZM8YwPLad+rsjQZPzftcrieZ+aSRItaBAArCOJCV8
	 ErFQpLAuz5zXBXpBOls6kMVQ7NCJhKeEg3740z5sN/Yj9nq9biBkUcQ5ep80X6Bfo7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Pj5kGGCc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XyJ2YsZe;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39FB7606A31F
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 11:27:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39FB7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Pj5kGGCc;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XyJ2YsZe
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVBM1pA517281
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 11:27:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	zNhqj9n1wmwbAvfb+ziN4jMsK3Fwi9pILNpOxJTin8s=; b=Pj5kGGCcfclLo8ar
	Ft9MTTRp26gTY64L1KY/u1mdyKUGTyUPagXu6U/wdQPo5+e1hGsEGJlCIFNB2yDf
	jmAqdC9nbEzb8YEx7/B52U+6uuZg9bbbIFRJJ1cPHHG/2PbOtBKkgI8wrZLx6Z7C
	u5QnD+b9Nu9Gqmk3sUklWjyCU45Ap+aX3/npoZ5TVJ3mOdurcCyd6/FQhTA9sH7o
	H+v5KVW6P5ZibRNRHeEGWQnW1Aks178jNdQQM/u1lOwVRTfblkV2eU4F7xCtpsxw
	iMGKK36WxWd4ZyXSL5DrQYvsckpg552/r98874hZo7RPILDplX/MPmLBzdaabRMM
	WTVHfg==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwp3y00ca-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 11:27:25 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f7b17fa68bso79718105ad.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 03:27:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798716445; x=1799321245; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zNhqj9n1wmwbAvfb+ziN4jMsK3Fwi9pILNpOxJTin8s=;
        b=XyJ2YsZebKR5LFUZ92RhNfnB4RavcsWr72jY1zETVaAGifQSIUjBKh0rUmJg+T5MXd
         zlEnRVCNcCL3390dNdUbKxRps3r45zBACM61vdO/UUoq3Co5cTSl6mMUDfASoqWmi+RE
         Dc9W1PcxDKncleDdRdoh/tv2n2AXmMS6SOfoIrDZxaV8zunA1wspNggJ0zA3AgKs2FSg
         fAs5R+ClUnBWJ6a/iAhYzKEWCgRldS4eo4wPv3kJJG+eca6UoGXZ7oBYB5KDkX0WYdSt
         rZA9TFbWy5OsEAN/R4iKNRxTQ1/ptHoQrObNV1JM0SwWwqFTK/Nn54SuNlTIyN8Y5vFK
         ekrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798716445; x=1799321245;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zNhqj9n1wmwbAvfb+ziN4jMsK3Fwi9pILNpOxJTin8s=;
        b=fm1nwU+fHTlaiS1A0Xsuc3W5niCqPrMzEeXYfdybWkKlDjhRpkc2zjnSW0sy61+qI0
         mp/92xtur/9XwA/gKDMqNI+V6J/73HxUgAcH8iYhwBTEeP5tchLg2z+ZZrVV7+5rP+Ke
         L9dlCdxpdAFnc1UphgJ58omsnEYuKSz2hAPqrZnaz+lPFlLW9ckwUfc+E0ZDOBPrRc6R
         HLHT/XG1l7cx6JDFDYMpLSqGbIAn73P/L8++sJ2bLzWFPoPQ+UG2t5eeEpbTY3MpPK/x
         AYpASSBefP2T99iQQKyHBhEeV9RnQO4T+tJVljj2cvicdVAVVHcLWPT3ZOlBgMK2ze0j
         Wldg==
X-Gm-Message-State: AB4q+uGnQdo+1UWTx5/zR3utDfn74rsWaHbfgC9TVxsHsyt8k7FL3VWT
	uV/D4sFyZ9ymvw+LngyANEmPh9vI+QNYhRIccUvIfWBqaXzsz58Tq/bFO3gVa9ER/nWMssrnbNp
	rxec1O9CkSx8/dxkkFjz6qeOmEfuKXZOc5VKN4ElK2iaifvMg2UuHS6GzxMq5g78ojbpD
X-Gm-Gg: AZFdTZe04T5yu5sHAVIgHBqd9N8NB9LEt6jdJNazHJo+cBL75tWUZm97aUHmY2XYCP1
	ZptSoJHCRe3wXHdxzb2yQms9dchDv7TPWqAdmwmf/Y9WMF2sH/CU4xHh8GWngqm8/wf70IGvWcV
	6ItRs3BeoVfmoIhhAwm3zLaaaDNKWGlodwy3JCbbQgE1ZRc6WRKwWS1s+MCdY9mULWGhDvWGXgn
	IBcptxKJ5tY2RfAi64dwgvCzxUbzXRGAVkYUMrEYwJT0Sv3e5lcqv2Ik11nr619SYXgN9/nTfLB
	Yasi3EeDqWojAcRyX5qAqqNgX9z0GM2v4BXBxdNAZ3iXd6MXZgZpo0mzG7OfhVuuutO1NPEvQdB
	K19GK5zd1iZa2QkASibserv0I8OtOnMPf4V8Ei6mhCVzMB12NPSZJsSyOiWbh0dxTKdmWvzUvRr
	q+NPEJzP+vR0cVruH3v4zDk0OrgvPYZTr2l4dVktUK9oWoMz2hytBcgWSHDUVBxLHFyqAWH4c5K
	o+y
X-Received: by 2002:a17:902:d58b:b0:2f7:6742:1c98 with SMTP id d9443c01a7336-2f77235fb80mr249306935ad.42.1798716445056;
        Thu, 31 Dec 2026 03:27:25 -0800 (PST)
X-Received: by 2002:a17:902:d58b:b0:2f7:6742:1c98 with SMTP id d9443c01a7336-2f77235fb80mr249306745ad.42.1798716444559;
        Thu, 31 Dec 2026 03:27:24 -0800 (PST)
Received: from [10.79.117.97] (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f79964a40dsm170330915ad.47.2026.12.31.03.27.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 31 Dec 2026 03:27:24 -0800 (PST)
Message-ID: <c38bc02d-c694-4c83-ae94-a5a0496c0834@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 16:57:18 +0530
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
Subject: Re: [PATCH 4/7] arm64: dts: qcom: glymur: Add ADC support for Glymur
 boards
To: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        Manaf Meethalavalappu Pallikunhi <manaf.pallikunhi@oss.qualcomm.com>
References: <20261231-gen4_adc_dt-v1-0-0e0a9903e8cd@oss.qualcomm.com>
 <20261231-gen4_adc_dt-v1-4-0e0a9903e8cd@oss.qualcomm.com>
Content-Language: en-US
From: Pankaj Patil <pankaj.patil@oss.qualcomm.com>
In-Reply-To: <20261231-gen4_adc_dt-v1-4-0e0a9903e8cd@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: vwFukHCK2j8gXQ3Kqit-zw3qO45egZdo
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA0NSBTYWx0ZWRfXxk3AMCqwAQuL
 fO1U4Wt49YLX8tBBMp8TraiTQ1dHhc2+JMRYqegvmD8m3Du8ixsE8vPKN9TMv0R1QzZHBmWdik3
 3hutSJ3CWz+rLn5g/4WptAAwyetUMXc=
X-Proofpoint-ORIG-GUID: vwFukHCK2j8gXQ3Kqit-zw3qO45egZdo
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA0NSBTYWx0ZWRfXxU3NSxK2HTxq
 faQjWpbBTuYq1KFYhIpaLpoGs1aetBCkXS6oVn+i/tWJ68B3L5FDjxMZQJiKJKus53aCI1/gVcP
 DkpybBZTnz3enexTPFGDpfUP0WM/D4B/Tr+rOuGC/tqfn6mZxheMTnwqJu3Z//uJp6oQ7yfLVPJ
 JFwck6rdYPuSgse8+WbX9O4Y9cwhlrQmhImVcHyuv2MoWHxlL7K1olqBQqlNtwk7nZpj0rgWgZh
 fmbzyKtsk+MbCT7PRRKkupBa/70SmgRePLQ8MIqw+NxQkb5J3Tln/su5S6mke4M9bI9BVtE2fdh
 rclTR9M+8GZEaQ4EBZ6wHO93KXOsmUGAX/MS2fY4V60Z93GaWqex0Q/4iHRrALR3cJ9lYpulyKE
 7s6+9t+r2LVYjcb9CzKOkweArxcD3us2ZNCffLkWasc1lUfgjmwt8EbMIRlauWB1/6aHChnuLXR
 kZ0fnvrdBAt4c0WJa0g==
X-Authority-Analysis: v=2.4 cv=IZISymqa c=1 sm=1 tr=0 ts=6b363c1d cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=Eqvt2jLpX7t1LZFotqkA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_03,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 clxscore=1015 spamscore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310045

On 12/31/2026 3:21 PM, Jishnu Prakash wrote:
> Add the ADC channels under the PMK8850 ADC node for the
> other PMICs on the board with ADC peripherals. This includes
> voltage reference, die temperature and VPH power channels
> per PMIC.
> 
> Add a thermal zone corresponding to the PMK8850 xo_therm
> ADC thermistor channel to enable temperature monitoring.
> 
> Also add io-channels and io-channel-names properties to the
> temp_alarm nodes so that they can get temperature reading
> from the newly added ADC die_temp channels.
> 
> Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/glymur-crd.dts     |  32 +++++
>  arch/arm64/boot/dts/qcom/glymur-crd.dtsi    | 192 ++++++++++++++++++++++++++++
>  arch/arm64/boot/dts/qcom/glymur-sip-crd.dts |  27 ++++
>  arch/arm64/boot/dts/qcom/kalambo-crd.dts    |   5 +
>  arch/arm64/boot/dts/qcom/mahua-crd.dts      |   5 +
>  5 files changed, 261 insertions(+)
> 

Tested on Glymur-CRD
Tested-by: Pankaj Patil <pankaj.patil@oss.qualcomm.com>

[...]

