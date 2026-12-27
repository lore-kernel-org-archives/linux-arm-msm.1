Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798358409;
	b=4/K59GiK1FGQlyQojA6uT7x65kKq+AwENzC6OfBmD2085Y3LS+ZIpf+eBGKOVUHFQWpr
	 dPxu3Nl1nCmHS8IZEUZfQckOZHtyPhEu5vuatYAy6foD5yR2eZgZChcZO6BM43zPxQO9A
	 e+gm1loC+1FY2qJ9Eru/eHunf6xuBsOG4r5/5w48yRhWtjEhmm0JRTXeBpSP4p+SUaaGJ
	 6S3P6qc4Q9YYCvmjexdvRktQ1WlwAO7Sxfy8wujY5ujEGs9ve23BMano+Ewtroh70g91D
	 iuSihYtH221eu8/eeriWDxY50o7/zfjlwok80+wz5eUqP97baJYAjyPbBnmOAEi4DDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798358409;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=RfI4w1iVqtynWi1NIgekfAW71/HHLv6CF8HIlkSM7Vs=;
	b=YqUkBGA6h/XQkU2e7iLZdPB+B5K2zZlszSWRCE6bp6nXOfUprvOSvDhwyGx40YEhkFmt
	 tEJbejDQFzipkhOypzK3nPlpCbBHtevmi7zqWQN0N1JpGHTAH58BlGr26eBFPQZx3l5Ev
	 QbvbTAIiMp7pOnLY6pda0jaKmec3hZb2PnuF+R+rah1R8c3KV+GNTiJmna3IEGVeEAemt
	 hFWM0SG2wTgA37jjGkJYJ790ANE3m7tKWCoDBjG2mqlbjt9oex+QyGzcoWB3tMsNbgcFO
	 C9nXZTSoVSO4/aFPP63+qXEcRvB4Y/XAv4zpnxnCILkM5tbrROUZ7gsYYUQ+IaDj/dA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dxHRWH3H;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UVygSdny;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2BE8606A31F
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 08:00:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2BE8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dxHRWH3H;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UVygSdny
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BR7ucV61554549
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 08:00:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=RfI4w1iVqtynWi1NIgekfAW7
	1/HHLv6CF8HIlkSM7Vs=; b=dxHRWH3Htfh+BTwMs+JyLTYD1MNqC3Az0lOUJZFC
	wugvVyK+YpwcGMwoOrlsgKIV8+j/kkfGUgXm3DlPdDmv5ogJ1QOZKEA/0UjUGprm
	nPinUYen31tn0YYAz+szhr0lt3UZgxc5hPX7YOtA5BgdsdpoVOZzUHtF/jqpU0jt
	GzRYFWvbg73M7jEAB4Q8pQ2mfO1bxr1ngXRiut0SiyKD2bqpbBpMdmQEYvBowudG
	/Lsviz/qdtp3LJ+VF9/PHxR9+fThjivRJDmOmc0XdRj0D9PskQ7kD60TCZzidHsD
	niT2zipkkapSP/2KbS7QSVAMK3xrfomq0AFZ5b3tgk6I8Q==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt5ns247x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 08:00:07 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9538d0fc59aso930020785a.1
        for <linux-arm-msm@vger.kernel.org>; Sun, 27 Dec 2026 00:00:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798358407; x=1798963207; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=RfI4w1iVqtynWi1NIgekfAW71/HHLv6CF8HIlkSM7Vs=;
        b=UVygSdnygYIUjprdQ1ZkNVewQB6SUjYxge4YiDruF7EIar6Ik9TcDkTt2j+q8nctcg
         sJFNP+P1my0k4JRgP0UAaJeqVS1HhLV4f4pCk1WXazxnpL2iIST1KJObCSUGqTUzMtJR
         pL/pwxHBdwkJoWRnXi37pRFzBMhiDDTh+f++cBWWPdP0FzcWzCZ4PogdlfSc9fWK8sLB
         61TdnFtjaUZWhoGZObX7+bDiPg1L6/o0FAa0CvJSHxAZ0zFYUZXXgAmOo/Y4OeMBZX8c
         yie6teYYTDP1/l6ypC6RcJBwEYCiDm6BvB8aLs5h62etXxl00io8ZiMfGJbd3drOoXfV
         so2g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798358407; x=1798963207;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RfI4w1iVqtynWi1NIgekfAW71/HHLv6CF8HIlkSM7Vs=;
        b=xC6WijIWECKGBpCig4+My3I0bl6hwcPR7KMQB3E9/QIGX5NgtwrNdf/FFpTFsB1GK+
         fgQ7UT0aF/K6vRkKaPez/tFtGaPs6WNSI6fEky9yaU1494knEKoOgZOuWGEhaeezDjDU
         0dgAlMMOndQf2akDAQ4Srh0DNA054hx+bgMB2/NOoM3Xf+2CfA7LDOFYyUDVG4r43qyh
         YV8oruemfnPJxWeEfXhE+zZA5zAzpzW2Nu0tkbqQY876oVvMNwV822RljPFErpEqQEWP
         0+qAqcGad4rxKAUYYJbtFbuPV0Bvj8qV0dsrpcP/bCKMpUneIsC7I3qNFz/S1f4gk9ok
         0DMA==
X-Forwarded-Encrypted: i=1; AL+hErHsCEyhc1HIMnSPEiUM6JEEBk4jvI7MGJZPWhPqSQ5lmKYCG6VJNQJQM5BGeIZ0+XX7YjAw/LvWUyXdL2B5@vger.kernel.org
X-Gm-Message-State: AB4q+uEVDaN2kQMPDRKAx3JC+p2QumrOSN8vU7OBxit4JUdQch61yTfC
	7R1B30qyjTQDCEddQImNMNCBbOUZ/ZwMCeuGgFTIgmaGPMVe/4U4VbaGw9gelwwS4mKQGacgbOw
	2AKM7LXViE/Sa0WApZ1Q5GZNnS9vYiIHetrLhKJ104I/X1yzs+4ykpnSloHfCdgK3myjP
X-Gm-Gg: AZFdTZeOBdn6cx2K3eDMuQGn2ZiPdJt1sa3JpvHElDB7DhlVvxj7JyDbaHBK4kOZb3Z
	SK4XFzqZY+lTA1lzQrP3i6S37oQrHkcCEqHuNrkJ8NdGNDlPwn7sal+1nYJ1Yg9xgdN269+Ms1c
	YHtbjJIx5xHDLbaRWM29ora9LOv+TKO18tI25UAfodPL29TapgVM57IPwqr05UewEQa4p6xlJ39
	Hdh7/DkG6VrNC0tp0shNFnNCCzSDpSeVXO591ypyink+aTw4hc8+CnJM79vdG/C7JOb9LgcfWa9
	ICps0tnVd9dEQMUPidZ3zA04lKOEcaCO56ZHSY9xkAvqSJHeMGuNpZbQqiZ/qhVI3Ft6TOLmGlm
	DxPHfy1Uz7dDaSntHIdmuX5h8izBk3tC3MAlSkmd81D/gMHlTLkvhXGs9aKSJapwDGIxzXFRuGY
	vr+nuek9GygnPlMxQVMk8k1wR8xDKuMVk7bL5CCaz5vyichiONt0CETXBMCXzMTi6ZbURYZ2k0
X-Received: by 2002:a05:620a:aa01:b0:956:2dd1:848e with SMTP id af79cd13be357-9562de0c77fmr2155238285a.79.1798358406567;
        Sun, 27 Dec 2026 00:00:06 -0800 (PST)
X-Received: by 2002:a05:620a:aa01:b0:956:2dd1:848e with SMTP id af79cd13be357-9562de0c77fmr2155235285a.79.1798358406064;
        Sun, 27 Dec 2026 00:00:06 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c2e063ad04sm36698221fa.36.2026.12.27.00.00.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 00:00:03 -0800 (PST)
Date: Sun, 27 Dec 2026 10:00:00 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Mingxuan Guo <gmx472@qq.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: sm8450: describe the CDSP path to DDR
Message-ID: <lcmuftlczgkg3jpmcl7krmqge2judugy5ur2ynvkqdikrccydc@ibyfambyau7i>
References: <tencent_05E8AF06E9E594A59ADA9D5FADE482E9590A@qq.com>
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
In-Reply-To: <tencent_05E8AF06E9E594A59ADA9D5FADE482E9590A@qq.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI3MDAzMSBTYWx0ZWRfX/8CMJxah9zHf
 VFnriXZa8oSzGGjf3UuV/MSC9u/+TiI+/1iPUPaj67XmyvoZNXy8JivLy27CYqcQVeVXH6cBQsy
 VmgPBPsIBNxwE1p/enMmc/NBbJG1Zng=
X-Authority-Analysis: v=2.4 cv=NIFAaE6g c=1 sm=1 tr=0 ts=6b30c587 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=dZbOZ2KzAAAA:8
 a=EUspDBNiAAAA:8 a=RwXzsG96655chLNVQcEA:9 a=CjuIK1q_8ugA:10
 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: w8RmqLVVh0HzkL5FGrovvxNX0EeulxXw
X-Proofpoint-ORIG-GUID: w8RmqLVVh0HzkL5FGrovvxNX0EeulxXw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI3MDAzMSBTYWx0ZWRfX8uUrncZ8+lSy
 7e5bBcqutMajbtuW9nVVkr2n52EO7Tps9Cg6LSWUqhTbCYkyuN4n9Mq0/pltwGx+Pdr5WobiJCV
 R2GSxOhv5BEuRRRG1kJvSgd6BcHG7wZcEsFMQ4ksY5GhEL5bEbBrP4sSBUTVEHloWnQy0xysYJ0
 SnBeTwoTfjdDA6YBNe+IAekovs1bEOM+EOGzYfNfGG3IzKo8cF84VvnY1jxDlwdMbanGuWuTyq7
 iahHCQwcchmGZpxCbbvO5rhbhQCIj99hOwRdIjrv15bw4sPtaN39se9SxVSMqf46fWQaVXjrkH5
 qDZnd6GgO49vS4hg305pQVWIF7IBFybCj7VWQX5YxO23eOyk8pR2IOPVQPRHipgTtbAAj7rtFku
 YBxfw9VbB5dJ31ERzVFHX/auvziN9DZO8ge29esHjPwmqdYkHBg1d1jByaMRypzT+TFZwjAiCBY
 fi1m0TqW22tGKUgjYTQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-27_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 spamscore=0 phishscore=0 priorityscore=1501
 suspectscore=0 adultscore=0 clxscore=1015 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612270031

On Wed, Dec 16, 2026 at 10:05:01PM +0800, Mingxuan Guo wrote:
> The CDSP needs a path through the compute NoC to DDR during boot.
> On the Xiaomi Pad 6 Pro (SM8475), firmware authentication succeeds
> but the remote processor does not signal ready. The wait times out
> with -ETIMEDOUT when no other consumer keeps the path active.
> 
> The SM8550 device tree already describes the same CDSP-to-DDR path.
> 
> Describe the path from MASTER_CDSP_PROC to SLAVE_EBI1 so the Q6v5
> driver can vote for bandwidth while preparing the CDSP and release
> the vote at handover or on failure.
> 
> Signed-off-by: Mingxuan Guo <gmx472@qq.com>
> ---
> On the Xiaomi Pad 6 Pro running 7.4-rc7, adding this path alone
> fixed CDSP startup. FastRPC capability queries succeeded and the
> CDSP bandwidth votes returned to zero after handover.
> 
> The SM8450 HDK, QRD, Samsung r0q, Sony pdx223 and Sony pdx224 DTBs
> all built and passed validation against qcom,sm8350-pas.
> 
>  arch/arm64/boot/dts/qcom/sm8450.dtsi | 3 +++
>  1 file changed, 3 insertions(+)
> 

Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

This also fixes a regression caused by commit:

Fixes: 11a44c6087c6 ("interconnect: qcom: implement get_bw with rpmh_read")

-- 
With best wishes
Dmitry
