Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994065;
	b=muoelXwIdW/Z8DUGrE77OptFP3Vco1QCaoC7DrnklJ2NXLNlIw9iPdfyaYnhhrygm3G/
	 XF+rFyiIHDklbFHsDdzXXK7qlJL5yg8QYK/MQbHHVlMPqS5W+Gez0wgV0V9AXimp9i3Nt
	 nYVxUAk/YTzf7ZluqYmiBrlNsjffB6rkhPuOIVODw5imkZfSaOdPDNsq0zDIjAmZMf2qi
	 khXUidgjTYo00wdfpH1gB0MxFR4wjRKCwzNm0HZOB5x54gZObd9rY8qZXWwJILwBW43Gs
	 IHbq/fXxMqNpC9rqHjZV0GrAcjdyWyvyccfvHdZRhqBKRROV1cIXWV8UW165n/SfFhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994065;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=E76nSlUkZYoK3Ur2VqxRaVj7e3ZVa6mmyii7fBajMGM=;
	b=yGgSGub2gz94w3g7d/xa/Zyg+weAnzr48UXIMFdKs0mQFavDV6lsHtJlqClV6D6RgBL5
	 uxjRfiixYA90uum3nFAGy+q9zm1jS83pvd5/J2L+X4Nmo0LDa/h1kKgQmgBM19hhu/87Q
	 46fQXG3OIfBC6slQfNLdx5q44rJNwzv+myj8sOAXCsBSK1OSxp38kUtBZlfvzUMhY0rax
	 TdxJkX8SdUcRSFTOwhIGpWg6EjjAEIwNgSSaSVPOEYM1Ry5nIQwAnd3fKFP2eMUoy5txI
	 +vm6OLVnGg1P9TlJ/aVEALLypb9KmVr44O7KeerqJw8HTM8g75zcAAZVtZSce63bviQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JiMVA3ub;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yeh45ORi;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B35A606A32F
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 13:01:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B35A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JiMVA3ub;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Yeh45ORi
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pXea2956628
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 13:01:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=E76nSlUkZYoK3Ur2VqxRaVj7
	e3ZVa6mmyii7fBajMGM=; b=JiMVA3ubqTf9TxcOzFcZoFTtDsAtsndfvODYTXoo
	jRHLvUHRTHQEHenEGdKGjnRYeuPWD696ruVv3RKrz/9OMKorbp0N7vgqzFGKuyfB
	7IcvVA0Ib/ZUDPzETt6wFWMHLhjS385nWXHnLVByyjLszSjQhGR8YqFmcyWNBIhC
	0ht+58VwJUM/9riTUdNFoxVdfrAC2/MhKWXrsIaWRMAL87iXD39Oi+YPKqzg/0Ad
	U3q5aa5BslQrgOnfo4FdLxRv0ULYV/wWa5TJ648ka7e3hm33esM3mB9orl3e8r8D
	3VgO13QB1RmDNtKAFszIt45ffOZWR9iFZkfv4n1V3823pw==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3hw31p4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 13:01:04 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55dbf67a45dso10314341cf.2
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 05:01:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796994063; x=1797598863; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=E76nSlUkZYoK3Ur2VqxRaVj7e3ZVa6mmyii7fBajMGM=;
        b=Yeh45ORioS8hcdSf0TL1pKkYOPrN6gspLa3/+yq2Txz/uk72UmvrsB9S/OProf14h7
         ZwH8RMnvjCZqgYP7S8OTq5yrXRiO91v1IX+gXugyhzcQOURMr1fhB1wRxclBS9osW//b
         lwOytJNqtJEGoaJSiAxXyC09rRI3OGCHFqcl70tCmfw5VyRnvoegCAQFcVJvGf+wHe7O
         vQVVyQu8Y2F+IaP6IENN1c4tIohLVxdkg0ba4Q6MWQXhrDhOaRrtFQToTUyjK6iWkT+5
         n6uh4nq5rTgJg/jtUy72USEvra/nlTOyc6nxOMUx3hbHgcKUp+E0Zn5a+UlEAPUwHCRd
         /Ymw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994063; x=1797598863;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=E76nSlUkZYoK3Ur2VqxRaVj7e3ZVa6mmyii7fBajMGM=;
        b=A/11teEBJCRCQhYVMBLKruMUVl0SU+D1NtzRgfdYZgkcIv0wlsaDxQYn526Fk48ImG
         i8eCelkbOTfK6rbXMiAZ7t6EK3RN67AUiWMIp6rGkSx8605jEx4ySFFxHAZLUdlSWkXY
         deeTmRSfvna2/5/hT9NlAXY6NKoKruEAOjcBL023ck6nqN3RWULSlt0tUPDverUV5dEi
         7atpHMML3AJvWFUqIkTJ65IrlA2oMISenlIo6zsR3Y53ttOO5103X+wf6ZiI6danBV5G
         Xqquj0CG7dHJoyS/LfyH0hmk9xk7sNKKxL7c4/FrIDKzgeHfbe/Wn8eOwvW5WYxTg3Pz
         4H2A==
X-Forwarded-Encrypted: i=1; AL+hErHRuHMQ6o4ELreIrTALgsX6Hm2dmWpOpD1rTTDqRLX81VoUumFAq050o9Jc3cz+r2rsWe9LWzQ5rHHZa+il@vger.kernel.org
X-Gm-Message-State: APuU4Z9z6eJSeCrHxJ5wej0LHLJ780PNjNAhFbSGkvzK7HevgcMz/rNe
	Bg+lZsDxqYc1kFZEQDQIhWhwH4p309KCO8g5fPZW1YurPUM6l/w1OoY0d7zNy/OMAtSQYUSnGLE
	uAqSYRQry9sdMYxhyUHV6e3dRzkVdBxNE33ntOVD/CLSF5Wpj5QwfaMyJE3FRD6Y0WjgH
X-Gm-Gg: AZFdTZeDjGvCAl8EuQIlvJ5lPc1mNxv6Pk+Vstl3krqZuOuwZ/HqPHKDwIjS0kNuRWJ
	8F127JL3HAWtvbRMNuYogBXNjUKqJCfjq/yMoBOF+BNAkg10aBbLykxAZvhCu1SBUjc6fa4iLTO
	qyOENfzuNf6UH2uMw4T6I2Y8ud0Kjj1OAXYK00DDXZEmXnzZnxowVwjaEmOvUWKCrJSYa/A58bm
	e2AGXidbZcn0OTpSWybfuvQNQdZ0sNpvAKErYt/RaywaqravuBKbK+SKLX3irPloFfcGaACmzMW
	Quyj2xOp2eiXiXsjpvLKw7CXTFkOs7a4qXEggj5HSDY+uaRN2OBOMQzS++gVIBpvqBM5xked4C4
	Ix61GyMwZDuqC17qvHKKNnVPswmNL4uFevYVkSCrOi3ijfhQLwnCoQFE3/+btdkx3SqJOTCthIg
	==
X-Received: by 2002:a05:622a:40e:b0:536:990d:79a2 with SMTP id d75a77b69052e-55e990b4007mr45670881cf.17.1796994063237;
        Fri, 11 Dec 2026 05:01:03 -0800 (PST)
X-Received: by 2002:a05:622a:40e:b0:536:990d:79a2 with SMTP id d75a77b69052e-55e990b4007mr45669671cf.17.1796994062486;
        Fri, 11 Dec 2026 05:01:02 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a70e0a7sm54001105e9.1.2026.12.11.05.01.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:01:01 -0800 (PST)
Date: Fri, 11 Dec 2026 15:01:00 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Krzysztof =?utf-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        Ulf Hansson <ulf.hansson@oss.qualcomm.com>,
        Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-pci@vger.kernel.org, Ulf Hansson <ulfh@kernel.org>
Subject: Re: [PATCH v2 2/9] clk: qcom: gcc-glymur: Register set_hwmode_dev
 callback for USB, PCIe GDSCs
Message-ID: <wnpdr4ciefgwrf4dgfv6wsvyfes7ebksrdjx37u7fdk4phum7c@hw7ync7c57i3>
References: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
 <20261208-usb-pcie-gdsc-suspend-v2-2-9d9ef2e48434@oss.qualcomm.com>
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
In-Reply-To: <20261208-usb-pcie-gdsc-suspend-v2-2-9d9ef2e48434@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfX0Bs+k/MCV5lg
 V49FqOVFFlypddthyrI5StKa7Cf++VLua9qkf4bTPv4skjT1DPQfP29O+qcP98FlKVWdnvASDTr
 oiot6loah4aIRsByP75LrXDzTzaNroDBqXNeMUgs+HwJRVktOIrftRNcPFvdicFeCGbPOM4fHRr
 Dj6Ik3Xoh+OBRYzHouLJLsr8/jsGhCh4wpOddaaXAcNk9fx4udoTceIAg865+lIbuGLJE9o9oG9
 cs7RuoxwtypOo58p3yRmiQioXN+IBObhhGJdIUET4LxcU5JPvkdN1WG8M38xpvEkIqUxxou0yHx
 LU6L+7KzsZyBMShGWdeYHrUgwBbJcq8629mD6dfwL/sKDgrQpbAdgmeZ8EUsipUQwHT79WUXzCu
 jbGNBEc+62EP7XIW1W7EoGncO28P5sWgP+piKUNJWqtNTH2jKd+fc/CrooYDwDAo0ZMjbl84qey
 nT/a3HXxBo5xyhkMCiA==
X-Authority-Analysis: v=2.4 cv=ecCo7LEH c=1 sm=1 tr=0 ts=6b1bf410 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=KJZPgLzwd5gOjotcJNsA:9 a=CjuIK1q_8ugA:10
 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: 8iHTuG-2LYhW3BHWS3WcnbsvTL8opvDa
X-Proofpoint-GUID: 8iHTuG-2LYhW3BHWS3WcnbsvTL8opvDa
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfX2HBKlMwv/Vdy
 N04JdKjqB6IxPDWHJ5uES6Ax/+4JfPamK3aLAQjAz4Of5AAmHG/N6fPtIOiKjfjA5wmp+RCsWIk
 8NnNxaeNUW81GFudz2J65zfiA4cMfDc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015 spamscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110051

On 26-12-08 09:15:53, Jagadeesh Kona wrote:
> Register gdsc_set_hw_stay_on as set_hwmode_dev callback for USB & PCIe
> GDSCs to allow the USB & PCIe consumer drivers to keep the GDSC ON based on
> the requirement in USB host mode and PCIe non-D3 cold usecases. Also drop
> the PWRSTS_RET_ON flag for USB GDSC's.
> 
> Reviewed-by: Taniya Das <taniya.das@oss.qualcomm.com>
> Reviewed-by: Ulf Hansson <ulfh@kernel.org>
> Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
