Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796028572;
	b=vsvTvQMSTpulYFR/oteCIqo/EihbNFlNqXSo32BosOEx4cQZjqVAVvUkfGfk0mXvLW9S
	 KRaDDWXeGSrfYyVxZFcIudGXVa8r1Ri5NWG/utPe88As1A4Im+gp+wvnEcsxZJlgZmCDK
	 I5LjIbY3P114yhnIiMnrqGgJjugEzj6XDP6/bpa3whCT3V3gbSIgjD9Ydihkz6u+X1hOo
	 9JG7JkH3GAGye00yK/+DuWAnCQ4mrhfKzN6TbAfEn3zOeATSCGoDcgjRfjBXR9ErnwQc2
	 LbSincMtgj1/Htjtc+VRQAL1Gz0BI9op6oBS9kBd6wa5UZkxolSx3Ql1GFP6qbyUpGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796028572;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=/zAPC0zSqBTmbiz56oVLzcRqKIgmCLXkk/5dVIh7YdA=;
	b=abO/kKKRzNvdoyLe2PHCPL5kEZJ0jVaja9SY1TfCGrmQfp9XywNtSsTL48Iabaage0Gd
	 u/wGMKARgvW1WR/g6y18zE3tYbcQu5UNGxNCC2ogw6qOCEVwr6Sl9cMjPTMDjLyGuEVuc
	 bVoV9fDYpW2eFLAAYMhy+IRLT9pDTjeZeEDzfyZdimEjis31Pa9ThyLenxZj+kL1tTGHZ
	 KylVn7k9Z/J61Ffg13yOjaFe+M0dL52BZ2TxiuiyP2rQiw03JceqT94f9iSkc9+vpdkJk
	 iIWwp4Qvqd4HzNtBLnxoJrxr6u0RKFnrAvdo3Zkf9m+FjU6yXw4IfRyW9SuSphJMPxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JwTbRCDo;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xowi3+XN;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FE22606A320
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 08:49:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FE22606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JwTbRCDo;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xowi3+XN
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5GOB13992387
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 08:49:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/zAPC0zSqBTmbiz56oVLzcRqKIgmCLXkk/5dVIh7YdA=; b=JwTbRCDoFCSv/sYg
	dSDa7Pbwq4S3t0iDKoCn3te1VOtIBm0L1Z5yhvKgCaOEs2tMFlcVX5OAFEAIBpd+
	heqfoOy43DozYm00EHmwcjthfvoOa1D4l8uddTLzzBiTEStHqBDVZezTpzP8hSpM
	xOSwwNbK30YH14WuUT8TI2xGsctdCiZHQdhThmN64+tNLOGoOUdA2dRRBoiAmtD2
	Z6cMCkRw0KfvMhY+OZmWf9leaVsDW0M8SJo50vMBOszUq8T8CcpDjUhiCDLaTOcY
	Ph2gqs/fqhoItmQolUu+SbYiKuuGYWG7BTk6Ka+rzoz1nq3XU0erF8Wo2RwKJF4S
	P07qDQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j90c1s74v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 08:49:30 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-53635fe2335so15020731cf.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 00:49:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796028570; x=1796633370; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/zAPC0zSqBTmbiz56oVLzcRqKIgmCLXkk/5dVIh7YdA=;
        b=Xowi3+XN/zd9Jf35hrALUuJ1X/Z0Zdc4LUkxOkmPS0lI9u2RhoRh1ezCG/6nTUXZku
         uEQ3iXFPsqapKGCZvvlKsWSRnxwrFH4KeaZGE8ck41DoJACwxUvS4EM8N6gWYvOqjaWq
         Egkk8Nb/0+lWk7VBmgTwntIfHfm+5Wpd9TRMwA7gm1M8f8LtH93Zsvw18BYquvePaY2w
         DCgP9sxGwCo6ppCK78aUH8HKvzr8b2ck4WZcM3igMyp4FDnxNKHo8UIC79XBX/9DIMlT
         TOfSlmhCMjGlc99t/OSoeKgswcYj7/yIxV9cSP3k5z3LYc/h1ez0PZOMt3GZFoxCGTVB
         oesw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796028570; x=1796633370;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/zAPC0zSqBTmbiz56oVLzcRqKIgmCLXkk/5dVIh7YdA=;
        b=kRI+aritGAmStGGSaF1RwlQfrFUEZDbQ6uzIk/6dSMpE4ABGRtyJ6yQR9iwon0ZMHs
         dTXQvpv5yoqtdFVdeft+TIZazCDdUAgcTmi30C8jXw06XXGV6wr7y+pOwA7d+dw+YdYW
         3onygjFkclv/d95C81gS/yydiY65Rj2nXO73lhh7uKn+NrjYe/eYvL70+SDEm6vn82qM
         GbME0BGKAf3DJyk+I1jlkaHjskCH6DGGrXt7kzbhwChu5gQ5sXW+j8nHG1KD7x0ftne5
         RWmLHLhvgPl1kK7+wIEX6iG23KYXhTkjZkwqV1BsNPQz0FUHHhnqm7g03Bzkzn+7SYhf
         BjjQ==
X-Gm-Message-State: APuU4Z9MgOmyOL7c16BFw2OMDI108wyBvGALMuR+bNYAQ7cXZPjGSPbj
	FZDYNykkZwk1TOFNpmfGTO+1sXGJHAKYPXM/yowpwZDH1NdTjNrbq13C++mxjqxusO1sq7ei7Y5
	DpMt0Kh9tORODWy3NdASFgAFrzbTSjZBL/oDURCqsrThz1AbF/NEgc3yOA97pbjiRdrRX
X-Gm-Gg: AZFdTZdzjhsz2GR2fPDUaV6BsXQ7ojnH/9+flEWq29njUAO9n45GiJvptkXjRw93Xvn
	L+dhUe+TwsrYRfBqKWecuufBmMqyBc724c7KAAyqusVeUkzS1hLOJI0GP+0NsYUWw85x7ogH8aP
	21JnRM3HCo4FA8egJ3h0OI6xG95Zp7o1tq0e3yRL0PZoCwWCagd/xbNS53ftw/Wl3iIVus3BGKn
	7qilwT6CVy77GTgcJa66QeQf1kq8B5hkwZpBSa4cIGaQ87zkRjDj4EBH9FjfgUw4Q6unuUpq6+o
	HugW4XS9MBI0RG1zRrAc23pqrzepwNrzefAZuh75Rc0Wk0K7DH7IYZ4a89o5O9wWdISMlpekfgX
	rGx1BcLtP5kkVM+lnkjHJtZMBS7woyWzrualJIPylmYML/H591hEbnq2+q5jAtymyFzB1hxs=
X-Received: by 2002:a05:620a:8719:20b0:949:b116:182c with SMTP id af79cd13be357-949bab698d9mr5369673685a.6.1796028570113;
        Mon, 30 Nov 2026 00:49:30 -0800 (PST)
X-Received: by 2002:a05:620a:8719:20b0:949:b116:182c with SMTP id af79cd13be357-949bab698d9mr5369670985a.6.1796028569640;
        Mon, 30 Nov 2026 00:49:29 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc42bbsm1113437866b.61.2026.11.30.00.49.27
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 30 Nov 2026 00:49:28 -0800 (PST)
Message-ID: <98ac4871-bc81-4261-8d02-62c9677d9362@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 09:49:25 +0100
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
Subject: Re: [PATCH v4 10/14] drm/msm: tear down only a successfully
 initialised KMS
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov
 <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Archit Taneja <architt@codeaurora.org>,
        Kalyan Thota <quic_kalyant@quicinc.com>,
        Vinod Polimera <quic_vpolimer@quicinc.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
References: <20261127-msm-kms-destroy-fixes-v4-0-242b0a3f8e47@oss.qualcomm.com>
 <20261127-msm-kms-destroy-fixes-v4-10-242b0a3f8e47@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261127-msm-kms-destroy-fixes-v4-10-242b0a3f8e47@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=R7+WitRX c=1 sm=1 tr=0 ts=6b0d389a cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=I9VZCSH8xwIcZDvztvsA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: KGuTYaulhl_1qIlYkPs-sD5I9VoMmH4g
X-Proofpoint-GUID: KGuTYaulhl_1qIlYkPs-sD5I9VoMmH4g
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzNCBTYWx0ZWRfXxpUCW7vW6G89
 N6y9HBubY8XZ8Xslg3ncVxf3SM4Zo8i9YSb1hXRQ46W3m5OV/+smosbreQNLR0bt4NX4fRzAaAD
 Rm7GJY/mhyLxdl+5WmAKcuS8hrK8J49Qe2aDmk8kYiy/Q6l2n+q0KZ9h9Bf0ZvBRlgC6LPvj+e/
 zndL8buo0TNWX4MyLM/cI4DeWC0DJmFdrbV8vPL/HQ046P0CeGCCnWHnFYJd5QYmdh9c9pWnxKc
 I/4OnrMDps05J1VYuRU20L2UbJRv9daXhyQeUkCTo3wdZHatQcpXZ9CRpaRf6iTWBpSeMvrkDL/
 ccT5BkyLI9m6i1LHynsxX2TW5W76+3F/8qcE3KNGBC43lA4KjDwE188GtZg7AFOcNRpwZnd55FO
 6Ov+QvRKdpsibsazgZQ8Y4TZt6gemL7JqBYlwSW3z0DVFXJHQwCsXb4/cETqT6WJVtv6oG+29Ty
 HOuEIy5kAZc+9cWSaeQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzNCBTYWx0ZWRfXyCg+osNxkAc0
 QNcfS/aYMlN4l0MwO8RbxHna8POYd8nGy4bZZZzavN3n3gQaW9/cABYAW0tVfAllB6UKXolEEut
 E4DuSDqhbC0mDGM79G3PAxxLtlglM0I=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 lowpriorityscore=0 malwarescore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 impostorscore=0 suspectscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300034

On 11/27/26 8:44 PM, Dmitry Baryshkov wrote:
> All the kms drivers now undo their own failures in kms_init() and have
> folded their hardware setup into it.
> 
> Drop ->hw_init(), call ->destroy() only for a KMS which was initialised
> successfully, and remove the flag which let the drivers opt in to that
> one at a time, as well as the handling of a half torn down KMS in
> msm_kms_destroy().
> 
> Assisted-by: LLM
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
