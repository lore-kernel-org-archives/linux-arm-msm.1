Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796645945;
	b=h/T0W6EpqiLMOEAPqbAgvbS5XI0ZczfXmy0XRnKhwaaEatiiDgFKTEg0onT6thSke9cS
	 pxc6JtASwFlwl/GvNrlPbZA4e2FL3mRtGiAQgjMzE9tWJQ1ri/ChQUa50apnP2Jx39ckR
	 XAKCEzyHFEHlmV5UyMIZdNqPzkxphvCwtcLprrwF4Pp3LeF1L30LvbPm2+qYpddQyTeMo
	 VVKLHAOk1TWEmp9uIhvNN8nLP6Zkwvu7OUba5VkjH5Bqtoni+E1DjG+8Qg3TNSs7Ca+sN
	 elWPagF6/w/XVnJ5mIMDLa8maNPZ7Ee2guzPOMTyPWIO/rmlqGVhvqMLM6FuBRSQ8GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796645945;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=T5Ve54bLjrU0rlSkb0UDP2xj6A5jQ2DYr8XDsEdM6Mo=;
	b=nHdvu/JW4SH6+APSSGax1XBnBKkYZz62LhwIT4mpdozYJV/KWwh46i6HoevGdV1B3nKc
	 6LA21L5YP5SL1LFNKgCqyEOzW4IOyAojQ6EQan55slQsdCIKVebhZA93gGT9c5SOehnkF
	 0I/KaAX6j8H6HltbCnNUEG4wCVmfQAuKMRH4SVEPget+PafQjsNOaMvCwDEI67OzFdocg
	 Mh4it0ZOtCR4ANYPzQFtmB+gAnA6Wr8UcftT1P+JeML8rEVNJNNhGwjKRhwatDa/ORxiU
	 YeFnTAroEvM8/XCXbiT0hCLdZYuGZYxnh0ckqyPXdacReSegixX6JZj+ZVd6PVDur+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=laAb72v1;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=asA1NUah;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EE8C606A31F
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 12:19:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EE8C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=laAb72v1;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=asA1NUah
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AQDp82404934
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 12:19:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	T5Ve54bLjrU0rlSkb0UDP2xj6A5jQ2DYr8XDsEdM6Mo=; b=laAb72v1B1xOvhpr
	MUzs5b4WVjyNaLRLWtlXNE+G2ZPFgLL8G18mijDIF0Aus4mZRdMh6OL4Uw2NAI4y
	r5qtLdwX4FOnk+eBakRNC9JgEb0yJk4sD3F6qIWzpbuKde2aqzhDDcm2UlsvUoOE
	wZubjJnlm/2A3hA5XEOZqKX9Wx4cwBM3kMKaAd/DLyyP56rxDBcDlnzFkk+wBtJl
	b/0GrpvKFAW9K/Zr+LQ45mN9K0LrBsy2hwcA8yIjwZJlgRcVpEPZ89y10Zy/KzhR
	c/Ubn/XGcFdP3f/QKrlqPT21Ndqi5seSdrqV1feHT59ACXFdffSLRmdoke5pRxnB
	GFq+IA==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdpk0sptx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 12:19:04 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55d2d54356fso7269271cf.1
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 04:19:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796645943; x=1797250743; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T5Ve54bLjrU0rlSkb0UDP2xj6A5jQ2DYr8XDsEdM6Mo=;
        b=asA1NUahIDKDKiPesSYNKNPydDJ8Lb4LWuHvp/YvdsnYJbnwUIx30eN2HB//Y7SomT
         B4rI3pudqALHb4f7c6pB432yPaYLT9iDtDopSeNWdiOOmRldMVBD7Y2KUDyCimYd9t5P
         ltjb/t0NTOx9VWMr6b2V95Rg+QrR0l+s4cRmc47mB8Mjy9sjpVO8n6KyOW6j4gBmFuj/
         C15gvKyGzOYev0RRTAJbGwPEd5I9EGE1JCctvqEtjw1J04UqdAbvtrW9jqWeJyWJH44Z
         b8Re95K6R6OJrUXULm0jpO7drFTUpeHZJKviswSf4bQsfu0gljsPMJBjtXsbB0Czqcz7
         E7IA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796645943; x=1797250743;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T5Ve54bLjrU0rlSkb0UDP2xj6A5jQ2DYr8XDsEdM6Mo=;
        b=bADjrTJUJXSiZQV23ZPnYAZ5OwOx5z8Ol6xgv6YbmdPjdRVsPS+y2nwmfWJxk+JEK2
         wfAAOClwRIMKUorCW81MwMtpnCVRcEHK3DUXO2ix1Dd06juOi1Q+7ysqAmyqUsmOM0Iq
         PzmScdQcAJUR93/yz77WR3M7b2rBilLKgtuSnosItpCXhmhNyUQ7McklU77qHbJd7lYo
         JXuFdlkty4ALY9PcKu3I0Q2fBqwrlaIttyAnldPwj7jP+LP95FAdxC+jYw0orCZ5ZHlx
         vx1MATXovS7WB9cOcnKLpGv6Wg7hKyaGFHjZVtcQkuhbBL+B6vINn88/+yPCr92NsgVq
         3Mng==
X-Gm-Message-State: APuU4Z8wdy1evDuVOlx7vSjr8Q0txt6coC7YcEim6z49ppI39+yLYUdF
	p9HOPO+f+nj+aLWkuSyLB1AFdvYa+n1uzRzcl/mqD/VAeZbhC+C8VYvrHiWemzlGbSB+92UdC8H
	5/Fay1BFCETfQogITBUqYWJOWsmMXRbQNe2q99/LWvdPYfhOTeToFFM/JvAILZSr+qoX4
X-Gm-Gg: AZFdTZfEOKjpIpzs9KIkLUp0Txni+lk3WvYvMr+qj/su+e1P9Tugwyje74rCSmTx++P
	wW3y9Dlm6anbOyofjCmHcjwwcWYnUgjYAcSNNZRJRW8LTVoJdo7XiAN2UrSQSjRR3+TjIxlDbFX
	ZSWsL013XAq7pIfonXVm+QXRYVQh8+kyn2Hz/Y+9kwvbTtb5Cqp7iLPjL0GNo4x9SY9NmausVcC
	XEGN+PlzTzgSL9/xnh7E4gQ+ljZ2JMwbkYb0IGBOXZFWnyq2GXBRJU8drb8bs+4J2dQQiRcnJLe
	1yXLq2ykdiRrmWmo1rnD02NSJGcHNNczbDUXoi1Cr7Kys30aWyDp48xGD8rCVfj+/VJ3hpMNKT6
	SSAiDczndClFqvNpDillKsxrEXTvzbPDeEveUi/pNjICK6y09tCwUaifjMCXZC8+U3Ik42w==
X-Received: by 2002:ac8:6890:0:b0:538:40e2:ba55 with SMTP id d75a77b69052e-55e45ec0193mr122311131cf.0.1796645943531;
        Mon, 07 Dec 2026 04:19:03 -0800 (PST)
X-Received: by 2002:ac8:6890:0:b0:538:40e2:ba55 with SMTP id d75a77b69052e-55e45ec0193mr122310851cf.0.1796645943055;
        Mon, 07 Dec 2026 04:19:03 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c526bdb581dsm360976466b.79.2026.12.07.04.19.00
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 04:19:02 -0800 (PST)
Message-ID: <3b87f5dd-9b43-441e-bf64-b9bbfff58810@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 13:18:59 +0100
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
Subject: Re: [PATCH v3 1/6] soc: qcom: ice: Fix clock unwind behaviour
To: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Harshal Dev <harshal.dev@oss.qualcomm.com>,
        Eric Biggers <ebiggers@google.com>, Ulf Hansson <ulfh@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        "Martin K. Petersen"
 <mkp@kernel.org>,
        Gaurav Kashyap <quic_gaurkash@quicinc.com>,
        Adrian Hunter <adrian.hunter@intel.com>,
        "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>
Cc: linux-arm-msm@vger.kernel.org, linux-crypto@vger.kernel.org,
        linux-mmc@vger.kernel.org, linux-scsi@vger.kernel.org
References: <20261203-qcom_ice_pm_enable-v3-0-86f79ce468b5@oss.qualcomm.com>
 <20261203-qcom_ice_pm_enable-v3-1-86f79ce468b5@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261203-qcom_ice_pm_enable-v3-1-86f79ce468b5@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzOCBTYWx0ZWRfX0cz0AyOXZ1v3
 t3bKST1mrks+unBHiAx7lyeVM3SCwJ5J2Byh2lyDzDZYlgy0nxDUrEUokv+yo2IS3jyZSyq2sFn
 wlpIsPI6b1PqCXTz6DiVQNsHX6UwkSnrJdPuwE0JX5G+X6vFfAeNtjQBwiUlH222hOW/A+6IOct
 yK3HJXiooHiHxuNdGlHxz0OaLRf9ymNIryFKUfyv6fGS0KGqgAV2vniBit/DWR48DSGEG7PouCk
 ZeZ7+0vdq5i+KT2qcj4U88vJJYP9OIkicteHzqsUYd/tunz79GLEGKQXn6F78OcSbdasmST20Eo
 PMheuhEDzfK1DifxIaRqI7PgxwRBOOpwWKxSmLkObjdIEIqnYKD42OBH90OxP1PzT945NklwM/s
 Z3eSFodRacpv/4qDmen6FtPvgYvK8FN7AxjDZxOo/BA2lSzsPsIRGOMQg7lL3hQLnNUYKdvCjiV
 ApSed4a+kHtGHSGvxTg==
X-Proofpoint-ORIG-GUID: CQNNnpvGmxXLUSG7eRM7BBltgpFh7vgg
X-Proofpoint-GUID: CQNNnpvGmxXLUSG7eRM7BBltgpFh7vgg
X-Authority-Analysis: v=2.4 cv=SvIFe/O0 c=1 sm=1 tr=0 ts=6b16a438 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=E6zwWeCtYy7uWme69ysA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzOCBTYWx0ZWRfX4ZofCiQE3d6p
 VwvOOUelsxJ/52M0J1IefPJv+C50Ask707PZpjybm8XQwLvsQgtxp/feT3LXJLbCqfAMCzq0NVl
 1QDTFQ6RmVhJA79OYAb0V6TpVg9CvMs=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 priorityscore=1501 adultscore=0
 malwarescore=0 spamscore=0 impostorscore=0 suspectscore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070038

On 12/3/26 1:22 PM, Kuldeep Singh wrote:
> If enabling the optional "iface" clock fails after the "core" clock has
> already been enabled, the core clock is left prepared and enabled which
> is wrong.
> 
> Disable the core clock on the iface clock failure path to keep clock
> prepare/enable count in balance.
> 
> Fixes: 0d5dc5818191 ("soc: qcom: ice: Allow explicit votes on 'iface' clock for ICE")
> Signed-off-by: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
