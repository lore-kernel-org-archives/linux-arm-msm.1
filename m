Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797337946;
	b=dyS7TBglubTJ+2AC9FTiRG7mxUEJTqBcye1SlvvU4U2ArJZZvMkROTDr/en8e+MkzyCG
	 k4lIpqdwjw5kum+cDbxD8rMF/18ffcoTOE3ibKkSxhdJd68UlHGxK0QhNXT0EnpEq3dLO
	 GCSPhqrHFTc+A94aXg+qF1H2uldNiz0/jB5+lV7XdMj6ExPxnTCB3Qk0vEKrWEvupB4H8
	 WvRi47JjFrT+MOK83pLhEodvMut7zGTxeUmiSrYebXjd1nuGH33djUZ4FG7MrdjWTFx8R
	 H9MT1vUqKdSfDtrtB+DowB+nSiES4SHF5iP/uA435PzfyFHDlyLARs4zL1QK+/7uIng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797337946;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=jisOBsymOmWfueR91NVJcgK2g9PGVKffGZMmZe1GsZQ=;
	b=s1q7PN5AjaFV3ToiFWDHNsIaMpZklghR82oMLHgaA7/nYzpJcNpbQ1MY49yRFqP8woC2
	 LyoVSB+VeYd22yr20B4tvMj9Mssm2FbLAja4yZ/Kji3a3x645uj6bA5X/kt0C2q2DVDzT
	 fFkUOX9fImOdyn4ABslJiz36ds0iV6VLolfbx7EmUg9b/o+prv7qfp/To94uWqt+odSNF
	 7ynJF7eWUlTKXdng36Wr9715iO6k2TQ5ToS3ZJ08yI/Rsfhy9GBEHDaiE4E2fOQ08rNG3
	 I/Zcr532wYfSRuPXHLGC+srpNa9liNGbPAur41hwsyNfOImpCNqW2dP/+IKGXh2EuuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MkBtM9K1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aQCk4eQ1;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0770F606A326
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 12:32:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0770F606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MkBtM9K1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aQCk4eQ1
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFAdLVm4029563
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 12:32:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=jisOBsymOmWfueR91NVJcgK2
	g9PGVKffGZMmZe1GsZQ=; b=MkBtM9K1HN0KwcIaIOhts5wpl44vDRmZIzbpOdfN
	sOlP8dHuvCH5W5KQhbzR+Fu74qr33UAe3ieZPr6fLvwfJyhHqTc3tK1btIg1zWL6
	adqZr/8tdJvw1XJPLBta9g0ipxCcoymxkuo7YRg3xGDSM2/iVMp18ZCul9OQyxcG
	qlFqF8F+BT9FBliK4qpnzwzfDFEii72or4KZuUYVuMr3QT11L8E+M1I0mXEdzDlp
	6+6DoM6N/3VRdAX/Ir2vTVnZhwGlHLsz8g+5Rvx9HCXv9CBQuLMO3wMVTi6bN/L9
	M5VMvGpKXCD5NLL4OAqwXJGrn4R9+XIn+PM0ew4hQzOppA==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh09uj6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 12:32:25 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f033ea9894so222510e0c.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 04:32:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797337944; x=1797942744; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jisOBsymOmWfueR91NVJcgK2g9PGVKffGZMmZe1GsZQ=;
        b=aQCk4eQ1DPUWt4CR4nNMJF7BjL/2rz8lyk4jtB2EO3NEIHZ/x/V/rlFKBxC4Rwc3BE
         Iukb21gly2aosFyh5b9Lt7NuXIGc7xo/pC0ZZp80eRYxwoUYJ2zjOc2JDUaKprfGJ0VD
         lPwpp/L8HmpvBORJsOn3Oz+PFGBMohH//F2VZ3YHnOmiCHjY+wXrfovp3p1IrF0v7mqf
         N7s/9N3rTRJjC4iilU9JezjQGFpHczA5/OKBUAbCKxMv2YpZZEDVVTahCSORonMvbK2/
         o2KhdfgncYJFWSzrjQDLYjwJ5aYtETAT0Jt+VSqWeYz3bqBZ36CxttZTbVwCAeY/S6LO
         LS+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797337944; x=1797942744;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jisOBsymOmWfueR91NVJcgK2g9PGVKffGZMmZe1GsZQ=;
        b=OGRV9dXdNv1fvUhkQKA0op/9pvBh9GgTzZfVeXVLEtSoLVojsgS5hqq853X8gQ9Si9
         O4FBSXD2iJpo+dEeCmTbPM7By7qvd0ROOjhGPlDggYQttjpHIZNDXI9bWhCqyKVr0/KP
         lkhb32CasdU/bqv45K/1ZT1imxVhlHrxRMzJX5yf2/SyPn3l1+aXSMpNfIFFTZxEhygG
         EBXRi+BkAKNX3jNNh7D1/nSWOjX7r3jScDwl/kkWkAk69DzxaHiPTOwK0Z5jx6SsY93G
         wJ3fSdY1GGrGOb3ZCI4bwTsyQ3ZH/KQq21tJZ5Myxk+XBEjr/vcjXdJeq3svfTgKBRZL
         iZAQ==
X-Forwarded-Encrypted: i=1; AL+hErFvpypkTzaKhMl0YL4q6+8MD7EyPCqi7zJKHd/3jq073yOOOVNTa6pgnBB4hX+iWH5+G4wMKU5QY4IRV6v3@vger.kernel.org
X-Gm-Message-State: AB4q+uH5nnQtqnS94wdMtXZKHu/A4rbFloSRljzp/mV1W0NL+eq78GlI
	TTgNv4J7NXRplZTUfBc1yddvq6PwNc8M9PELmlIsaXBM9aZrWXLCQCe4pj68wSvT3xd8St6TrMD
	svo2YQRisjDNW0pS812PqoMJmkNvMuKZ236yWc0NDxpylElk0aCtRSm3CniXRCU5CMuMw
X-Gm-Gg: AZFdTZdaOmt16G4G4GPeZ4TbvvHf+Y7m3B/kG5JQDxUXJsxWyABB3mXs10o+dx39Xkv
	LjRLiErii+1pasUzWu7P2tiRy69L0sWz3J/6vZS+q1OJJO9w7cZZRvbK88AyHnODZtTmO8IEGXP
	aqaypMiUFQ/tVp2uI4h1McYWuBtm6eeS+lXKhK0s9P0pEwDc1U34IpxzFma1o3qeRxD15j/ew8C
	Gq4JAxl4XAwCqW1F3dvMQ8cXn3tHyDKQA+28gAXH3tLJaQ73VI055nOX2bE6jMMW0ysd8AIOfvD
	1gKUgwyxc6iXBXcsvuUQ6KygNIPXe9GjsutpVpbDgVNY0/fIjPgi2djNdBHqaQPJ8H/ok5Hkibq
	hQALR7hCwwXB8PFalaLC3lPDaadhT65uZ3W5HBKJVIfoojUe4J95vMcbDG4pbZwyDt0AyNzDEVw
	==
X-Received: by 2002:a05:6122:50c:b0:5c8:46e3:ec57 with SMTP id 71dfb90a1353d-5f1800a4f62mr4152248e0c.1.1797337944080;
        Tue, 15 Dec 2026 04:32:24 -0800 (PST)
X-Received: by 2002:a05:6122:50c:b0:5c8:46e3:ec57 with SMTP id 71dfb90a1353d-5f1800a4f62mr4152226e0c.1.1797337943508;
        Tue, 15 Dec 2026 04:32:23 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b17sm3695339f8f.10.2026.12.15.04.32.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:32:22 -0800 (PST)
Date: Tue, 15 Dec 2026 14:32:19 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>,
        Radu Rendec <radu@rendec.net>, Will Deacon <will@kernel.org>,
        Robin Murphy <robin.murphy@arm.com>,
        "Joerg Roedel (AMD)" <joro@8bytes.org>,
        Jassi Brar <jassisinghbrar@gmail.com>,
        Srinivas Kandagatla <srini@kernel.org>,
        Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>,
        Robert Marko <robimarko@gmail.com>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Viresh Kumar <viresh.kumar@linaro.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Wesley Cheng <quic_wcheng@quicinc.com>, Frank Li <Frank.Li@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Krzysztof Kozlowski <krzk@kernel.org>,
        Georgi Djakov <djakov@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, iommu@lists.linux.dev,
        linux-pm@vger.kernel.org, linux-crypto@vger.kernel.org,
        linux-usb@vger.kernel.org, dmaengine@vger.kernel.org,
        linux-mmc@vger.kernel.org
Subject: Re: [PATCH v2 02/22] soc: qcom: pd-mapper: Add support for Camano
Message-ID: <njofoi5kfadenksoiz3bfov7qjsy42fsjmxsdywivtpneilpjc@oqbbersdvuef>
References: <20261214-sm7550-soc-id-v1-v2-0-05cf157bf454@inferno0230.in>
 <20261214-sm7550-soc-id-v1-v2-2-05cf157bf454@inferno0230.in>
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
In-Reply-To: <20261214-sm7550-soc-id-v1-v2-2-05cf157bf454@inferno0230.in>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfX0/L9kI2ARcSj
 9g8K2hsE5PHesvitIbZfh8BGQ8xJG6giA9OGC1s+SKvvfGTXEW6M/2KitMZqIPfFTCRqSIPdua9
 eyV/FGfVG4/0y9oCFhQT8PMpKuIZ8ta5omt68nnNix0vLnAmvOfUGFFZu3pcbce5VKwoTUU+N28
 Ww0uxoJ9IT504UVEdaSQuVdDUkiefG9B7fa93xfQk5036NRWfwHgrDWS2hDeLyFP/DAo7j0KIS4
 DnRD5g4iDqpnb8mvOqvclTAtlAkwPUFRftg1ndGkDvCKs/7KGrci3b7GJrUCNbTv6CgJAMjM1c8
 fa4whp83c3cOjC2+yP39oAQ/V8r1Iqo7WrE7w3X0iTflCXmqf1yELcfwKLVF5q89IZ6uKOMdHd/
 12bcYPl0z0x7QbUEW9S5UUE3Rukb4JD+0jJe9j3FeIT7FgER7Nr6MjRMASQ2Pzuh5oL6blefZjW
 yIjqFXFcdANKZUjtnAA==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b213359 cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=pcp_vEgg3rxU9ewbONEA:9 a=CjuIK1q_8ugA:10
 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfX3il2UrT2lt3+
 e8N9LjAIzWMfqZ6Iuo+sAkjFNvQx6iEWHIiHp8kstc+3x8/MW51h0QApSoxk4BCsi1JchYRjEXh
 UBGiw1ERHQ5GR6WTU0b+Kitcsms1aK8=
X-Proofpoint-ORIG-GUID: ksHixtD5tp2RAz6dnlBJ89zG2xdvJZvW
X-Proofpoint-GUID: ksHixtD5tp2RAz6dnlBJ89zG2xdvJZvW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150049

On 26-12-14 11:06:20, Aditya Choudhury wrote:
> Add support for the Qualcomm Camano SoC to the protection domain mapper.
> 
> It has the same exact protection domain configuration as SM8550 SoC,
> so reuse that.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
