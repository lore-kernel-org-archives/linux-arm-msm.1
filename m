Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797254576;
	b=Tu1FhCwG/FIsQE2fKvdCPZBhH6h7LJpj7R0VkYrx4CQDjDyqTLAHBhyh4lM1iU7rIYCO
	 iO4ZaFG15431/7y7aY4NOojZxlnOsFz6ORYrOukQcFRBuyQ8xL/7zNHA6XHdKFJ15EFEW
	 yXcr7wtSl4tnJXHHAohuJ9Ay4rKLNiqPKg5Wd7YM1w83cAe0Xq9WmagSMR9BEHJqMVVyF
	 yl4ycslNGuQm65vzwwr+AB93UKx2oOJf63mYZRGEeq/9hNA7iTayO9sn5zHINqXMlX/U0
	 /WIbDmW/9uCZe+04LMCERr8mXCcaKJBilVTbWarpHwPnzPJIaEeUTctu56iEoKsE8VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797254576;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=tQ5P4CNaAeMu5n8YFfotkjAhkfZN3Wv2Ypd2ahbWY1U=;
	b=DF+FabrVU0ONn9yL9Ha3+ndr/zJbyVr4ZC2OOK7yi+Tq4MCPMLULuV72wmVHzDZ/M5Ri
	 UDxRpTtMuIuAMUS9MgKjlUPLvcFHloi/5bVi1Rq41juyfEd/bLiVLcvSb8g87T0ZqQ4xN
	 kYcZ7FDr7HIdpm+IebEyXkW4GLU7LZw8UyxsP/FtRj0KAUqj17aM0fhaCkSaIODA6e6df
	 BQoLQZSXhvnNlYIk4skjxzfDePI8G5gLn/ZKct4bO/ym+unECbq2OMN9b8opJJuEjWq7K
	 JF3Q0yqSyAlRtvozPCAbhNtl0r42jooJVN6/vN714OoQUYbw/wHsLgq+rRoan9Zvcrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="EYQr/OCE";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gFi1Kxfs;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8829A606A31D
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 13:22:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8829A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EYQr/OCE;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gFi1Kxfs
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBHY6s1966738
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 13:22:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=tQ5P4CNaAeMu5n8YFfotkjAh
	kfZN3Wv2Ypd2ahbWY1U=; b=EYQr/OCEGLEhIEj5vhJwAaN2d2BBeys+hCZIlSIZ
	nRa2o1UCIHli0JMtNzamV6wWjjISnFk8xTJDTps+4sLzA0cKurSvmmMhrGuXS0co
	aNsG52HX0PhGxsxEpIFztunel9ptgb1WfgFbN8y+9Vc40VHxL9eGNrrNtS5K033L
	3gWVx9g84jLsnpWXG9Qfl5DIvnXyNFx60kXAZ1GtQM7suwHT6/mBkaTv5AM88KFT
	tK4Ol4KOR52Rp569eR8txkkxgn96d+tnXS/ZRS6g96d3cR1OrH5hMHnTm9QVjZaE
	9XC0XODlM+4K90KOurC3i65rV+92rO1QrHDl38CUgcjNCA==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjdnu8vbj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 13:22:54 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-53661e036a2so65019371cf.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 05:22:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797254574; x=1797859374; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=tQ5P4CNaAeMu5n8YFfotkjAhkfZN3Wv2Ypd2ahbWY1U=;
        b=gFi1KxfsWNPYmDqEetJZDm27gmoE7cU3G5uOvpOnTAL5NzQcV61qupsXMTdmBINs3J
         DsW7Lo0f9fJvsEWHmW39RPLvsowcVDRRGsZqdQafAg2O+HM8aqMmLjojS2BavzmAzXHW
         VnbzNouWC6nH0uzL7ywzAFBHb4tfYdsDLTbbSMFqitBVyje5ZbNugVLnZS5fXUR0iQID
         vQf0wXKndJRRZwTAKEbn4sThldbbyA0z4hrnwVPiCjdqDZkSXtoypyv6l9O2ZGn+lFE1
         bktLF0gM2fKre7bkXwnin3bxjLWlKGZsfZoY6e7o/8/cQq75pnpYXQTZX2B4LEFYsBIS
         CcJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797254574; x=1797859374;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tQ5P4CNaAeMu5n8YFfotkjAhkfZN3Wv2Ypd2ahbWY1U=;
        b=cfK0a8MBLPOpDAm5SpFgCOAfn1OupdX/YZezrI3Y6rZQLwxna7z5ygzqf3AHFW2l9D
         ABDLDPEDgrvzfM02HiYQAvvYfjXV8xk3qIc7WNhd4BUtifosKWYR6Eqt1iDysIIvEyl4
         0rpjDmXkEVVHb4NnTkGEX9bdRSBo9ieSIsLuD0h9AVR+wn8ISeiS/RWagwYT4MnhPhWB
         7j7alnZSUQaWcKmwIqsogTxCg1Ceb+OfTdhyPOSSIT6ZYS8dXGdb8+mZjScwcpJ11MiN
         QcfOCQT0umyy0+zu6uT7CwjnOGtve9e+qpmDHyjZ7VdM2pXp0KgJa+EqIps9luisWYJV
         V57g==
X-Forwarded-Encrypted: i=1; AL+hErF+oDZtAbrxvFVGiLIlUp2lJyWbyo6QQWexQDMMpRWUgOupnubBpEV/zQPvG/mciS8VSGsm+8Tf6aKCChVE@vger.kernel.org
X-Gm-Message-State: APuU4Z8Lb2myRKrl2xIX+ANtfKcVJlNFv53p+R1aXAFNhv1F+eFYGt8S
	ogvRVo3nIs+unZ07QteqNHq2CC/EnlsnaDjrKRqALaC3GiHyNpq6dLV8UjpMSq+bhI/TnkKaViL
	bZmibJm4vdk/tEZFLcl2LvGUyHOf070US4UHDm51iTlr3//nr34QC4kajMMN0P+OE8YBLJarGpl
	Ov
X-Gm-Gg: AZFdTZe2VhVkqqyMO5REG2/8sO8MRyEd70kHHrL2L8H1IfMP7wMAWH/sPFir/fNZ6qE
	cHp7TKNAOtzYjR28jYz5Pab9rlHxxv6Qz6b1FIDbLryNO2Kba0DMSJ2zydgqjjn5Xv5mbq8a8SD
	n3c8ZzPP5GluyhqIm5V3W0UYEWQvwCywXt1NJ36CAp5Qy4YDpEaqNqivHeDhB5gd7y0VPWmIMxW
	bvISEQXCgW/+4Li0dEBtVqnb8/o5KSl1bRU+EnoCiqNnmiEVwTJlTkFsfqGRaxsPcT7qrXtJ3o/
	IWiZnkSibrHn1/mAFAzlLKCPL2NGj+upev+07l7oRsCi0H5nt6QOrR6TF+wX7ufjUpedYULa1cz
	wCQVsIUXdsacnG6mHJyefxyTRmHSmMWxeBfRoLyxBj6D59R1U3tpwIBgZHI2pX4tYxm0O1AWjBA
	==
X-Received: by 2002:ac8:480f:0:b0:55f:9e23:d45c with SMTP id d75a77b69052e-5602a6ea160mr8208851cf.17.1797254573548;
        Mon, 14 Dec 2026 05:22:53 -0800 (PST)
X-Received: by 2002:ac8:480f:0:b0:55f:9e23:d45c with SMTP id d75a77b69052e-5602a6ea160mr8208511cf.17.1797254572917;
        Mon, 14 Dec 2026 05:22:52 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a70e0a7sm278616525e9.1.2026.12.14.05.22.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 05:22:52 -0800 (PST)
Date: Mon, 14 Dec 2026 15:22:50 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Aditya Choudhury <mail@inferno0230.in>
Cc: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 4/5] clk: qcom: rpmh: Add support for RPMH clocks on
 Camano
Message-ID: <eewvgrizg2duy5fhjmbmblrqngcsmchp3ia64vvmjnrx4b7dtq@ozoyh7viaurf>
References: <20261214-camano-clk-v1-0-46819cc1f5fb@inferno0230.in>
 <20261214-camano-clk-v1-4-46819cc1f5fb@inferno0230.in>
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
In-Reply-To: <20261214-camano-clk-v1-4-46819cc1f5fb@inferno0230.in>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MyBTYWx0ZWRfX031ECkww7/1F
 FgZgix+HB0+nLGe53erkZVQs0tdzMr3VaBm0RpxDReYjvG57x0mA2lvwC5G9PBBlec6xsqBpf+Q
 7nk5W2AoWMU034Ip/0j5YJ3qUzyhnyaZENAxQLAZrfN4tPp1/1WSLdm862HKNNlTA3zMDQ70N7Y
 azznUWBEW4mlLSndnCVgmML+NwAohSOvjc7Gcl8/HS9gSoKFDyusSaI4So/dsjbLRTkavWnponI
 FEos3CZM63mtn3l2NhaoGoSM8qbsWB+WuL1Z63GEJGHsnn3VGOvjVs5elW1b4RnIlIhbqf0NdLh
 Bf7yHXHZzEE/cm30CuoQnI674nK+vbUGhIX533SnszLjCgV2+L56E+A/+hYHqIWz5+iWZgpK5gN
 LbzrrC3XO4uIl5goy2uST0x2zBxZkMefAghGlN/lQW7Petcbu8Pp89LsbkNZMiwqfe7pFDAWxcz
 Cdk92E338IZMmBgolwA==
X-Authority-Analysis: v=2.4 cv=KqzYSmWN c=1 sm=1 tr=0 ts=6b1fedae cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=e_63XvbMukAsnnsCD6UA:9 a=CjuIK1q_8ugA:10
 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-ORIG-GUID: 7HMIVSv_ZnVk5bC57X9VXbSPLiBUz_ag
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MyBTYWx0ZWRfX6J2eJ74bCYRP
 yBTvv3XUx+mya8PcXiMPS8DSefhqWf26CMLzqpzzXHaP+UQhVuWOlFA9XKaz7pzrK9CWqADIPhp
 HkcGysB0U7q2UDYgIFTls87Z9y+TBqw=
X-Proofpoint-GUID: 7HMIVSv_ZnVk5bC57X9VXbSPLiBUz_ag
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 phishscore=0 impostorscore=0 priorityscore=1501
 bulkscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140053

On 26-12-14 07:17:22, Aditya Choudhury wrote:
> Add support for RPMH clocks on Camano SoCs.
> 
> Signed-off-by: Aditya Choudhury <mail@inferno0230.in>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
