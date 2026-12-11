Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796993941;
	b=yIGTpdMc1IGYdXJ7x/Qw+0rczVsCdNAEozXYvKLae+jJjtQIV1axvrki6LRDL+X7VAII
	 brLF2o10FI398SM245r39THVskJC1k2Zq/lKYWxmQRc3sFNB2lyIJy4MAtCa1CoqRG7zP
	 Xfd4Pod8Ykgd0FyzzO1Di5HqSWKe+2LaDh2UpMgIZ2ukOhSU7diq/uknPjxZchH2eyNEL
	 Rbuf/qpU7+dKKi966x6kKdYShbxxugrHygKTBWx9fiKRJfdM4SK3PRSiQxIJmn8qq2uds
	 9xrF1gB9WLiDlnZAsuIY5gs2J64Hth2FGZuY8gS+UeNgC1cO7V983YHUeHnoLB4+scQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796993941;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=RW1d+8Y2G3lohySXRh4CB4lYYCXf51M/4G4/oCCzuAs=;
	b=Vs9y9HxXLTqeXQSZOts7CXWcGYNDVDn30xMVuyW8ooux80cEbuKYtIMaKblhV3xpLrOf
	 lHP5TnH+lCJIlnPlDH7l7S3IzOQ0tTB1Dvuqdpn5788aTGld95TFplDot+5qNqm+k8q5c
	 313Ms+uDyW7Wq0sKmeX+PQBD4h70PAjdy+AFw4jl1lAgbCowVKIgibupdk2C5DR8+c8dL
	 20apcLHpOZ/W57nlb+UxdmH2yyoSqt5S9/Wvpz4bgdJI6+M6/436WxxojttWZjJ5t6617
	 f4cG6RT8MfoyA2qQOhbMkczdKAqkqq5QyvLKhb48z+dSYTeYZYXlCP+cUB/mc5zX2Hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Tm7wFTvp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bd3ECXOy;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BFA8606A325
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 12:59:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BFA8606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Tm7wFTvp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bd3ECXOy
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pA7w074106
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 12:58:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RW1d+8Y2G3lohySXRh4CB4lYYCXf51M/4G4/oCCzuAs=; b=Tm7wFTvpGpBben8q
	bNfzRDQ+4+9K2WCsLWHBUxUj5gT8C4bmTOffBKsAA6EKU5+HAWaPD9WSseS3uCF8
	pOdWVLmVHF5LiZgs8xERUKlCAdQ5WB4t6BMLQt6b699eJ6M7DKr+r4O1INxlRkbp
	Gng03dyUNQiMKDyMd/qg95/hXsvYOQN8RPDqtciNC9f71KUvCZD1x2s5albxfaIt
	ds17HHQd7S8yT3kdIE7eaMGGxDyvAlz08ZiWjalaXqdWh2tH99jjXLQShUNsd8wY
	Jl85rd+mhsuwuXtc4lFJ29HakO2OCv+VTA1KYffJNvEu0ygC2gNCEoyfePATXnOg
	nY9+Gw==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt91btc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 12:58:58 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55e7c8ba388so2710381cf.0
        for <linux-arm-msm@vger.kernel.org>; Fri, 11 Dec 2026 04:58:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796993937; x=1797598737; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RW1d+8Y2G3lohySXRh4CB4lYYCXf51M/4G4/oCCzuAs=;
        b=bd3ECXOyXFPl/KFdCaAXRYdp+IghrC/s/4yxnnVCC6/TYC/2FK8sFxklsZQKgslUdh
         baOwlFVUvbTBmPariM1AMotLhm0R5752P09olttPsO3CgqAp8uwSd0zM3sZ3H9MegvcM
         MI+8aAslyz6acIOJNagcVNZ3VJ++9ltPdDjPUEjX3x/FiAOAClExLLr79Org0TUOqPf+
         jHKiPhm6+sZOIR5V3jx7bJwX939+SKUgy9pFY8gpKV17BwhszsgtdOM9kM+cCJcZIAff
         3P0/Xvf3yQxAeMP1pRmOlfnzKek4jsKIyux5D/I4vFuwHCst2bDfwgz1hSYlFeEPLwyX
         nOEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796993937; x=1797598737;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RW1d+8Y2G3lohySXRh4CB4lYYCXf51M/4G4/oCCzuAs=;
        b=mfTneB9TncrAQnhj29MtL1fs6+8WJDBWECMCcnGDsJi/zPX4NF2gSDkrRh9fH2Crs/
         XUScG/432rzlGGDLELi//LthqqRKf0p2hRy22FYjLaJfhm2CP3sDwvorhGBL8kaK0y1S
         PIWeH0BeVeVwWtKdoqEK1qI3V3AKJ83wYXizO0+15zvKR8PeR+fRQthNLzxDxndOXsBR
         4p8IxDrl0Rlzl781aYtspoRAYGuN0RNptjVUlmmh/M41Ooon2FOZ3i1OtZD4d9TWHvgP
         wH5+VD4KfKu0H0f03HIDd1TudIaIxz339yOwtVfeDt9yZBuIl5Z97b0YTFUWH4UA4dlk
         h8sw==
X-Forwarded-Encrypted: i=1; AL+hErH3HskGipk2Iam3zUamz7lqxu4TWZp6owm94fpofEiRFk3k4YIcTWWtwodUilVELXTJSAGeb7+c5D7g9omm@vger.kernel.org
X-Gm-Message-State: APuU4Z+NFNeRmrBI+GjQjjq+a0fFkFhaobCS7boWxJfunLP2Aq1iSvu5
	9S0JKKoYao/U1ENPCxZPCFsHtmlrwzc3pLyAU0Zkpm4vXdhBYbSb/27jHgTZHJZ2SEMMEeTvLQo
	BTHBgovH3YwDO2ERMUzMl5JVQZ8wtG79SD4BQ6fOiaEsW1T1A+/8WjWjifcf5kuh9GaP4
X-Gm-Gg: AZFdTZchvMGBVmuawG/RU9vcdwTm7E775+DW2W1aCw/MVhS8lTVNLXsb4wXblP0RYvx
	oc4ngWob9fjA7IKB/WF5IPJgOS/+4tr8FqNCalHQznnwqrxAQAG68gK3hHaFshsVaOk7g0OKqgN
	/7IlnovB5IjZvWha0PHlx23Oene45zm7mBrHinCwJG8d6FA674Q2iNVtPeisThMhjkMyL3MjEq3
	SiF395KiizMlMjo6PEgE9T8bUFUEWvpE4Yx/sMhAm3QfMj+ZSouIvJ2qoN47Cx2s4lbgi4N/lE4
	ASvtNtjih2nqjDq9SJJQjoomhjZzi+DwgoBqsZ0VBIAZ3B7rkeWlXB9JUPI9JQwkQcTXfVPWnnV
	Wg3HB2mO8g+3lZZWKloVDh6gBzJ0dW3+6+QGuEJpaKsCN+Y3aPYKDCtALQXAKGBcnTaC5OdQ=
X-Received: by 2002:a05:622a:9d8:10b0:55d:bbaa:fd0b with SMTP id d75a77b69052e-55e9fc49057mr14878381cf.1.1796993937108;
        Fri, 11 Dec 2026 04:58:57 -0800 (PST)
X-Received: by 2002:a05:622a:9d8:10b0:55d:bbaa:fd0b with SMTP id d75a77b69052e-55e9fc49057mr14877791cf.1.1796993936442;
        Fri, 11 Dec 2026 04:58:56 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c55d0bbff8csm77800266b.67.2026.12.11.04.58.52
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 04:58:55 -0800 (PST)
Message-ID: <29a3f090-14e5-4018-bb3e-2256d3e8fb5c@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 13:58:51 +0100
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
Subject: Re: [PATCH v2 2/9] clk: qcom: gcc-glymur: Register set_hwmode_dev
 callback for USB, PCIe GDSCs
To: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-pci@vger.kernel.org, Ulf Hansson <ulfh@kernel.org>
References: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
 <20261208-usb-pcie-gdsc-suspend-v2-2-9d9ef2e48434@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261208-usb-pcie-gdsc-suspend-v2-2-9d9ef2e48434@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfX2NvXygw/g0vA
 eWtmZmGkMs6F46pXmDlfWc8Wx72lp2V8Z+bjNuEcXq9ktCpUJ+6d7qqP586jYHjeNugWMvb1as6
 QV+mRG/wKuTQkeMPtxRh1Q3Nm57zBVs=
X-Authority-Analysis: v=2.4 cv=VJBIDNPX c=1 sm=1 tr=0 ts=6b1bf392 cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=0_xSzOOGBmS0dUOJiU8A:9 a=QEXdDO2ut3YA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-GUID: 9x21NuTTL0k-blRTqX_OLmg8GvfnkHQA
X-Proofpoint-ORIG-GUID: 9x21NuTTL0k-blRTqX_OLmg8GvfnkHQA
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfX1DAtHrv7WdA3
 7FVNxud2bth+5pfuG/mMP4yaiEVEZ29alurBQtIvgzKLqfcdZzPgX32aAv3LnN1hBQaGwdZ75NA
 M9dtQlcnB6xnZyfqs4RnOFYet8bkLqUAbeChAQAeujXnS57MCsEoTMIRn3rX44rxDfF7UhzGfdd
 7b6ksYUoX2cp/HyC7csNjLCFy58hrnTswyhSDrEJhh+v/RKBgEDcB8X1qs9pW4pOUD/mHz2zs0F
 TPP0guXEIzqgfE6sGU6TKnvEwC+2hoby2cnVXe+8XaymNdJO71naUECtNMYvErp9maoSQUnI6sV
 FsUOOq5Z1wGNfFF6rxq92j1I09VJpSjh1AKhaIGenA+dotlb/qPv8HoNdQ/3Ve8tKUsuCUJggVF
 mZk61I1o2MIxTsaT6pibvrTKlXxUJwgU90OVlI9YFiDl9zpz4+bXTIAQeUybTml4piHR2SnuyNd
 D0gIvM34QU7UsKZKsRg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 priorityscore=1501 clxscore=1015 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110051

On 12/8/26 4:45 AM, Jagadeesh Kona wrote:
> Register gdsc_set_hw_stay_on as set_hwmode_dev callback for USB & PCIe
> GDSCs to allow the USB & PCIe consumer drivers to keep the GDSC ON based on
> the requirement in USB host mode and PCIe non-D3 cold usecases. Also drop
> the PWRSTS_RET_ON flag for USB GDSC's.
> 
> Reviewed-by: Taniya Das <taniya.das@oss.qualcomm.com>
> Reviewed-by: Ulf Hansson <ulfh@kernel.org>
> Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
> ---

Please fix this for all affected SoCs, perhaps at once

I believe this concerns the GDSCs that are in front of any
autonomous-mode-capable QMP PHYs (which is not necessarily
separate from the associated controller GDSC on all,
particularly older platforms) - so perhaps MSM8994 and
anything newer (or 20nm and lower), it seems

It also seems like the UFS PHY has a similar low-power mode
("hibernate", perhaps the same hibern8 that the UFS driver
refers to?), although 14nm docs claim that anything that's
not msm8996 should be able to retain state just fine as they
hang off of MX..

I think the story rhymes for all PCIe PHYs that can do L1ss

I'm not sure about the tunneled ports and I think USB4 GDSCs
aren't covered by this usecase

Konrad
