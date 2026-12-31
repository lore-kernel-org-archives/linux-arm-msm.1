Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798707936;
	b=OP0aylYaVA1q0UKMQS9kd0Fdj7muCLZr7wOvwtyNWHGe0XHY+BRD5nOIzR+Tf810eH3L
	 6CmCmnwgQDK/xsNn1IO2McAX1rwOiuaShXMGBUsK4RT2NBCMngiJsiS/sAyWncaZglk3g
	 uKAw1tKMWxsDLXg0/+N52ZZYm6UmDGmbw5Y7DqIDZo4dB6WsZZQ6E2pdeUackSQvd/Kqi
	 cmmB+RM0ZudFeABpZqYh2H6WrRQAgPzuMasQY70dfSnL2s+zDbW2IFwszZeql7B89LNBA
	 egOEEbQYXmb2CY4BJcncuqUUR5NfFvNRw54OdBFD+cWphNF4sZgB0JbEcrQojS9OOFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798707936;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=k2A/M+4/ETWtLWjxBuevmxzH13jQ0v3Yv9an9TDCmQY=;
	b=cqIXru/jsznhI1JcWYjdI8kpF+9xPJTsJS3uJHPrUdz+h6LVfFgKuO6wZJVdOig0mcuM
	 CVpJf2VK0ochID0V1vQnjD0YAvztzYlwHUHGhXEKD3j3DuWZF4rO7YcmTdlPkwtwNAzYP
	 qstprntFjC1IDZjk8+jZ7AUYcCIZ2ZPlJ/uuxlnRAHUIWH13mgSmOXSiSjTAZ3Fo/oWYq
	 fuwfBJRne+5bNYrmQqxuTxk7EsVIh0pegpjJG5HdwWS9KeVeNljqj3M/cp4IyMWZ7Aph2
	 bo9iQeUm2lOi6KHW2MePPtl4TPm+Sv9wQobVYkTAqm93fYgzXj9dasxNXQpD4rk2lYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cVLVmqYx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V2cEhMQ7;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45DB4606A684
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 09:05:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45DB4606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cVLVmqYx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V2cEhMQ7
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BV5u8ZC1366184
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 09:05:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=k2A/M+4/ETWtLWjxBuevmxzH
	13jQ0v3Yv9an9TDCmQY=; b=cVLVmqYxdRHqgngiS8vquSy+eS7AC25CnaYW5R7B
	M3hcmLgBteJ3T/N5OJDzF5FD/9vlz6k/guLXa3Is/tnecQKjY3s5t3vHyB7oIWWY
	NuIKXj5NSDJA7s74ixI3+QIKnLApxAyzfahWbsMcPxkA0mYSDhYmR3CIclVE44RK
	k9U9EktY64wL5m00eja1L0qg6jRzKvzLdE78Y1GCGjCq8+3hua1WfJoN1vaHZHiP
	n6kHPAJHwM13bNufyHKJ3m9hk1DPtIYpIZVNQW/tlPXuL+7lzPRXArl914ozaXLJ
	PckiGWvzhQtjnJgOczwcU6PDxDBMPzrBGNpT4qQPRVZunQ==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jw3m1te7g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 09:05:34 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-ce46c12f1b5so4811910a12.1
        for <linux-arm-msm@vger.kernel.org>; Thu, 31 Dec 2026 01:05:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798707933; x=1799312733; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=k2A/M+4/ETWtLWjxBuevmxzH13jQ0v3Yv9an9TDCmQY=;
        b=V2cEhMQ71WGsQulcE7PgeJI67Vh+GNQH5HD7/C+vg7dSDXscYarwbT1ELmaIJ9/Qf4
         NY66KLUzcDtPsRTJCvYq4aDVws89mix2BhZS0CEZWK0SOmTBZRs+XjgfhrNf0L0gnu0d
         EkhaUBsjbhmQ9MlUxOhdTyrN6oWnuLxpPFhLebRDk2Gf2C56EqiKWOkIqjHpqdznyfuJ
         IFOEHxeaxpnFe+43qH7RdY06ScwdpS654JDhDtr+O02kut+JCO3Yk3Zo5RB+Iui+sPpP
         ++X42Sirfa8sPb+Z5HcGNUrlnGqHyzxzAUauLJxSQ4nh/LlxHlNOS9cbrLjLJM0xCdCB
         I43A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798707933; x=1799312733;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k2A/M+4/ETWtLWjxBuevmxzH13jQ0v3Yv9an9TDCmQY=;
        b=sU8FpByysECyIJLHXsuQpuGMN2szFcTYZEWlsRo2c0Nk0VF7IMH6pj0SgElWJIHTXL
         inuLbJzXA5NLxZZl2OZdjKs0G/AVxQhQECyA12p6YqQmlLTI5blKxydiTEE+RpmoiaUA
         GfTeV0HInnjkWE+2F4kPCs9TYSrEfko9BpRMa+SlhcG40nwtPzSNOHjAUjiGfXykyfMH
         i/hKTlcSzSdD6XTpYx/irdnGhgi78WNjI4H5X+tOrBxlCNKLZu4ggBBv6moCfgYsqRdk
         joUi8cDTGTkVgwyV1suGPf5aREDUY6GcA8zHs+vE8rsOC4G0qRiJxMsDJbb3bi7kLRze
         SrIA==
X-Forwarded-Encrypted: i=1; AL+hErEzv3FNx99Hl0oRVLlbH/Nu/3Tg0FF9RJNr/3mHtTtI3QIIijgket/zRe1c7rO8c2hu5tDhh/dd3Z18KtOm@vger.kernel.org
X-Gm-Message-State: AB4q+uH2S4XdBMMyg45PjRnuzoX3cKPM9SXhY0QFZD4bT6BMnffoOzku
	DF8p26rcOhH9jbWHER5pfMf3zhGXs6UtS+icitGbBOECrvKaLgjNSW5AiGmacOs5ri+jwR2Y4GE
	83bBQIWfztwfva8MVhoxlNq7rMPCzr8MhmRR/ROQE1c2hcgSjzQ7kQ3jhKsx9FZnf3IZ6oTKu2T
	Jn
X-Gm-Gg: AZFdTZcYBUsFzsqpjY461nAuGuqXk0TbfLtyUKF5VVlZCI93JENI/jwcxeHg6ZWZgIe
	o1ubW/YLt2EPtNZ0Gy0/a8fNQN+PBvA+LFfQ+/4y1WBNSFh3j78enm6KYZpdnDca0EhQByZni9W
	tM5oAjRrMlRO1op/Z/SnEAYTXsoasviKr92Xye5Y8MRNwhGfgWofhXI1z0nEoM3zhGKkWDDWxBm
	kt2I4/3HEG2cJg4jfm6qPxa0UElzg9xpyp8j3If4AFshJT3kopB2TjfDZrmJGTYMRxgavlCZXoB
	mI22VplZouy/pYPyZAYdFFs1NBRWdf8ZXV42uRQUDxmO/mM8AqbCcyp2dkVhW/uiIDX0ZUN8jye
	r5qMOw38WljFcjhM9DWYeFpLmwJkFjpVYrPWo7oVd0iNJbvWZZUhriSH412dmVDlBkJKMRs2rXN
	Js21aCHfH3Hp0e/Df/ECi60zE=
X-Received: by 2002:a05:6a20:3d19:b0:424:9fc7:c5cc with SMTP id adf61e73a8af0-430ddf0a3f1mr27109153637.57.1798707933229;
        Thu, 31 Dec 2026 01:05:33 -0800 (PST)
X-Received: by 2002:a05:6a20:3d19:b0:424:9fc7:c5cc with SMTP id adf61e73a8af0-430ddf0a3f1mr27109125637.57.1798707932759;
        Thu, 31 Dec 2026 01:05:32 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.na.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce472a28a66sm9952867a12.13.2026.12.31.01.05.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 01:05:32 -0800 (PST)
Date: Thu, 31 Dec 2026 17:05:27 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Srinivas Kandagatla <srini@kernel.org>,
        Bard Liao <yung-chuan.liao@linux.intel.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH] soundwire: qcom: Don't program port parameters that were
 never set
Message-ID: <azYa17VJMVmUAhR5@QCOM-aGQu4IUr3Y.na.qualcomm.com>
References: <20261216133836.242910-1-shengchao.guo@oss.qualcomm.com>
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
In-Reply-To: <20261216133836.242910-1-shengchao.guo@oss.qualcomm.com>
X-Proofpoint-GUID: iIYS3bFu4xK1ibQfvoodRQ9bu0ouW0nD
X-Authority-Analysis: v=2.4 cv=X+/Hu2Te c=1 sm=1 tr=0 ts=6b361ade cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=1vXn9F-OUproeNspORAA:9 a=CjuIK1q_8ugA:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDAzNiBTYWx0ZWRfX7oZfvr5E4qaR
 9gqBcp7UyzWKPKyS/EGHlfDWM4W2c9VD8BXWh/GsOuTmUSY7uDVZHVNv80N9C5DaW0CFi4Z98+e
 aMCV3j4/MmC22B3wSfBMCVYxfnhu2jLN6sahIopd5oOAI2GLGpXN3FiyPY133y5GgP7bWUL4EHG
 urTxiQkySU1anHHu/smcG6Q0n6dkM4gOIgyewD7mRMK6jyDjFSqFI4m2jrpn6AnfBndnClTz5f7
 YZsrMaQAIqR6cs1wJewKtlNelYEfedON1xFsyJ3Js4jGF01BM2IqcLkUSFUCZvZXyPP1+EFcpK9
 n2OLQjQEhykdKURG1uHEHAPBeagqCjghxEAdbWQw8WR95K3telZPlWoqWi7gZcoJ4Kqgh8js21Q
 sNQ7oMfW9WFfHUh8M7VNgrZGKfX2X+VmyDOFF2zvDc/yDvQpgJQYgW1DAurEFq3cxlt5eySbHzS
 ElTXtpPdbnfmB4K/v8w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDAzNiBTYWx0ZWRfX6SkuXAarz/SM
 DXOqNyipa2FkkmWN4C9rKHN+f+MkPceiCSE2UED77ThZUjuQ9dvLBj1TBZyayRjXQMB1W9/lzN2
 1RV9UdqC/PNQRHL2BsFiPrbzP4vajfE=
X-Proofpoint-ORIG-GUID: iIYS3bFu4xK1ibQfvoodRQ9bu0ouW0nD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_02,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 clxscore=1015 malwarescore=0 phishscore=0 lowpriorityscore=0
 bulkscore=0 priorityscore=1501 adultscore=0 suspectscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310036

On Wed, Dec 16, 2026 at 09:38:36PM +0800, Shawn Guo wrote:
> qcom_swrm_compute_params() only fills the port parameters of a master
> port whose word length is set in the device tree, but
> qcom_swrm_port_params() programs them for every port. For the other
> ports, it writes bps - 1, i.e. 0xffffffff, to SWRM_DPn_BLOCK_CTRL_1() of
> port 0, which is the register 0x100 below the block of port 1: 0x102c on
> v2.0 controllers.
> 
> On X1E80100, only 2 of the 13 ports of each WSA controller have a word
> length, so this write happens on every speaker stream. Since commit
> 55207a5b6959 ("soundwire: qcom: add multi-master support"), it also
> triggers:
> 
>   WARNING: qcom.c:1234 at qcom_swrm_port_target+0x70/0x88 [soundwire_qcom]
> 
> No other effect has been observed.
> 
> Skip the ports whose parameters were never filled, which have port
> number 0.
> 
> Fixes: 128eaf937adb ("soundwire: qcom: add support to missing transport params")
> Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>

Please disregard this patch, as Srini's commit c447280e4d58 ("soundwire:
qcom: always set master port_params.num") addressed the same problem.

Shawn
