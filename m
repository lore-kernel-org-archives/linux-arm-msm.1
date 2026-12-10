Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796880220;
	b=4CXzQsfOP6uMMSrSZ74pObJEH2elNTv0B1Bvos8uz7bHx/+mEtv4Vwfe/2+PoGIpJXGY
	 L8p32T9Qzu2M9ju+U8p5grLqi5eC5LbnpSZEVYD5MBWuOnUWmDfuKJvo5OcHR9A/zscvK
	 BzhKC+S5JFL0RJvJD7xCN8EqsdIQEbG6pKgTvzxpoddeKOXhhr0CbOSy6CgTMV7z9yjTA
	 cxIYx9BXSmbKZUSpZDcX7fuLq6q5ZMDlVRrmRuDvBKrIGfHWQVkSJQYnUXl/e5C+CCdFo
	 rTAnTstADZl0CtGQFEf8oCyvnIHqBFjlA0z4kIiGTw+2Zia0WD9BLFtBhRzwTlUS3RQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796880220;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=5usqzePyLo7UIwHXH5iy8twwBKom53QMJ38ENaX26nw=;
	b=bghm2WJZFFP+eXDQor9XbyIP9pQMkQMPGTeFRgokbM5ssg3kCmN1CAe1/eTbzTR5Un/r
	 HEIT0rZa2ojl8sHKy4Xtf8IXoeJgSau5D+tmGHvuOyiNnrClN5DTlVJ5/FMRPcCepQA90
	 2+KrrVSQAF0cMzPCJIgHGSXMrZtWmy49gzSj+CEl86l6pcNcPP6oJ+aqOtWV/45rjKCif
	 zIlTUSXodE95CczXQ7bONbBeNjSI+OjmE5Cm09fnMfttBr16OKMPCfnm64ScEyiUfSwrn
	 edLL2WAUnXbmrmPQ/fQLJeYSWTQcBmKgIO3YvB+NyAQ9uoza4ltOs/YNZgFHa+vbMhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CBXsR2OT;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QtL8jN01;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6E17606A31A
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 05:23:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6E17606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CBXsR2OT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QtL8jN01
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA4tQuS1114400
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 05:23:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5usqzePyLo7UIwHXH5iy8twwBKom53QMJ38ENaX26nw=; b=CBXsR2OTUfe60eNF
	muIG6woK9OGOmet2aunkEPwaaF7/xojEHQGmh7gKU4D5mt+vg/MPjCF2a+nO9Qs+
	lz8uckiKdQOUtyHTmc1Kc3PkXShIvij58K9ZK/jFxk5r1N59lDcE2vzbsux4i8ly
	4fbooKU2HI0e6ZbK5fB/CZJ0LFdfyh7Bav8DUXjcG/C/tnnLsf/dtABcsFATSY1O
	84g2ELcPvsLHm93bDNnAnWYPaWtqgznRysqItKnI3c0L0MSx/e5nkj2CYmWd8Jkj
	LXkslpBFyiEMk7aXWH/JfTv8IG7hmp1ryKSPhdD8JfUjkGnNNHBi7YWuz0dafgE3
	18Jx+w==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8mrba4q-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 05:23:38 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b42c3dba96so417119a91.1
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 21:23:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796880218; x=1797485018; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5usqzePyLo7UIwHXH5iy8twwBKom53QMJ38ENaX26nw=;
        b=QtL8jN01XRiX0KmydqAh1IuCt3XLNVeNgc2miOdf/Mf9tijRzw+J0QncKDZyejciWB
         zpRUdDPXqP9LJjAF2afu8mxS37+xJe7PgOGA3E3dcUo86P4rzszcaG7OSzb0S7ZVGGCV
         1eXS97jaGnqVJU6k/Lv98kn/LLf0UXFF1fC/C8cwjwLZJMYVsjybJ29fuBBep5bqZ/LY
         hUno+WT1vNFEHMDwxMPA6oDPUPDl8IENHqIZV9gXmfiW91H4z3b0Cuh6k6fAicvSdU08
         h1yUPBBo24NX6kK7O843cgOGzc7+9Ex2C3LGcFvF5b150akgCp3tBMvRD/XTxXMa12j4
         a8sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796880218; x=1797485018;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5usqzePyLo7UIwHXH5iy8twwBKom53QMJ38ENaX26nw=;
        b=z1KNO7HIUB9X1b0+xyCjCLSqpKuS4fY85JoWmc37elHUI5Mr41MU/BCQo7CERcYNvm
         hYlGjpbNgDFaKE9slyMUvPbex+C/06JLblNlVCI6PwPX4UYTgJ9VIeIGhEnWwIcR6517
         JefdC9ExKTiFfHURsVUvBrqhQ73rAW5K0dwcMF+m/bq0oR7xaDThirE2TJesPMpRRtDb
         Ugn0vMQWRcbeTEaQbC0cc9Cx+5nYmSoFQwnAmGHunryt6XGUOv9kAKbAzVKFGNnqKplY
         u4TUUNWKP2TVeywuTRb6aorDJdPu0lUZIzswfb5qbmuWmzqz45qUm7I/pNTgKtS2xy3f
         4Njg==
X-Gm-Message-State: AB4q+uHz6vDs0kXgCUltW7fZdkCSEz4DCX5GdoOcpxPVEzu8dcGgXn0h
	nKPfKVv6nUn0m3cF4iGdWj281nMvV1HxCica1pqzc/Rf0Oxfom7cvVeXK6r7JNhPURuZD9Jed3V
	5fgs+MgURTaYK5qtOXJLdsgZGDwPow1pYdODxpnFOjWYnTjXWM2zZtbKV40GSJjC4wlYR
X-Gm-Gg: AZFdTZdhoy4x6JVu0hfaVCJEOF9dfWOU153iU5lSN5H5N8eO/cdGeF/SR50BMXAp5Op
	yC7KUiF38ngH+Qr/RBBVjvtp53vT1Z3MzTwfl8yjBq677p0ZjJyTGMjqUwMI/4VvHP1i27WUedt
	tJ2OYGn7qYOhPS6ueLqxcWt05HsDe9ylT9wR4Hjcn+liXA0rP8zXnZiDy5GoN5t0lorTWTuabtB
	FLaYTMlTC1R/AEF1bpqbLVJCYOX+dTu0nrd0mG4iLMEb5HwJhsJQ3XEI6QW6M4t2gngZZtbvotZ
	643Ft0R7GK/RIYSRELsS5FKm2J6N+YPnowcYig1qmcZ7NtqVJQ5bCHTffNv7Daz84u3hDl/6SIk
	KnWeKmxlJH1/VftsnFbv8GgeKeQw4hlkafVFhNdyExJUofpQ17LtqzZVhf92qnBvmRwIFwYtD8D
	YSPwgjvKX2S7XyRQ==
X-Received: by 2002:a17:90a:38e2:b0:3b8:90a5:9005 with SMTP id 98e67ed59e1d1-3b890a5bdfemr1909390a91.15.1796880218293;
        Wed, 09 Dec 2026 21:23:38 -0800 (PST)
X-Received: by 2002:a17:90a:38e2:b0:3b8:90a5:9005 with SMTP id 98e67ed59e1d1-3b890a5bdfemr1909378a91.15.1796880217787;
        Wed, 09 Dec 2026 21:23:37 -0800 (PST)
Received: from [192.168.1.15] ([203.212.209.163])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89f803978sm1054562a91.2.2026.12.09.21.23.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 21:23:37 -0800 (PST)
Message-ID: <f4da159c-ea4d-40f3-a35e-fa6afb1725fa@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 10:53:33 +0530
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
Subject: Re: [PATCH] remoteproc: qcom: pas: Release DTB firmware after load
To: Anup Vishwakarma <anup.vishwakarma@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Neil Armstrong <neil.armstrong@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261022-b4-qcom_pas_dtb_fw_release-v1-1-d92d84a05544@oss.qualcomm.com>
Content-Language: en-US
From: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
In-Reply-To: <20261022-b4-qcom_pas_dtb_fw_release-v1-1-d92d84a05544@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: ot1LIp7jSWd__j-dd2vjWVmvbO-v45Be
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAyMSBTYWx0ZWRfX+Rb3ziYHy2TC
 7vcCPgNjOrL1eO/YVoWwBO3zT27bQOuzBtb0hKgeKTSLniDkuxFbjxRfr1JIeDgeT4SH95BpEgP
 fPOmIVcg7bn84tNVpiedCWbnyIFISko=
X-Authority-Analysis: v=2.4 cv=Z6V5j3RA c=1 sm=1 tr=0 ts=6b1a375b cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=VoKiTeCIJavVAOBWSpAthg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=OpgpJtwNEdfdaaOfhYsA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-GUID: ot1LIp7jSWd__j-dd2vjWVmvbO-v45Be
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAyMSBTYWx0ZWRfX/ufv1YseLyvl
 ZGkMYkI5pGASB7nf5VxWTauQdMNaPw2zep4U8HXYBnROko3900oSaG5reRZBS2JL6qJ5fxfCjKD
 Nkq+N+Sjwzwh+EnEaNf+Dl4wj79xZnbSs98PAFBTJuyAzTfVSgb9y3VobF0/Rt8sw3Ng6eVaKFg
 p/3wsByXe9pPL4XVs6DS/5eESu/ceYqNk0L5ws4R37AtUh0XEb6htpJGFw0qDR/ko1otSJBsx7C
 VyMpetMx3GuUHqpA+GMgSMVPRx0NkGqPemDB6GA8pNTTG/6IBYaucf+kFIdZa1UOfmU3uNpVhAR
 EJkzh5XDl92XMFU1gB/8ge/Nq0qCOqQF2hv0lPlbVIGG5iMXtXIe5kESzHsmpMB7ZiD6IJmOBPi
 vizH+krrRHlHLAM/rvt5GDAcQvcAnsly9W6TPYlGYO6X/AhRWwGjvzYI3eCYqXLWRCNxg42OgRr
 Mb1W4pH4so3imzptNxA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 lowpriorityscore=0 priorityscore=1501
 impostorscore=0 malwarescore=0 phishscore=0 clxscore=1015 bulkscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100021

On 10/22/2026 8:24 PM, Anup Vishwakarma wrote:
> qcom_pas_load() releases the DTB firmware only when
> qcom_mdt_pas_load() fails. On success the firmware is never released,
> so the DTB image stays allocated, and each later load leaks another
> struct firmware and an extra reference to the shared firmware buffer.
> 
> The firmware is not needed once qcom_mdt_pas_load() returns, since the
> metadata and segments have already been copied. Release it right after
> the call, on both paths, and clear the pointer.
> 
> Fixes: 29814986b82e ("remoteproc: qcom_q6v5_pas: add support for dtb co-firmware loading")
> Cc: stable@vger.kernel.org
> Signed-off-by: Anup Vishwakarma <anup.vishwakarma@oss.qualcomm.com>
> ---

Reviewed-by: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>

Thanks,
Gopikrishna

