Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797351165;
	b=J4C+odypQb9SxGYgT/OC5vxNz9Bx2E0lFq7OHcMgY3CVAzsvnIAd9VdWXmnSuzat2piz
	 0+LChd0vp8Vs5nVd/vk8jRGP8SfoBOSp/V/sRsjJ5QQowiowwgND2MHPrS8ztEIqNgdj9
	 EsiaoVF8Cnfi5FnKKFl3mLjxN2w8i8LaOGBcQwLn+OTRVi5BkwA2Kd12Do549lH7ihFj5
	 XgO4fsZfAuv2ezzbhA/wyU78MxprkHe37rOpqnJ2Jr9APlagRQSQvC6GFj3krFRc0q3B7
	 dTj7LlYNfAr34xUUJkEqk6GgZS+TNxhKGIL1Jv/jLOvPi35+PmJM9wYpoiH3lw3vKEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351165;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=w6bcIumFXxRIBlAJsWLRbc54Z/HjW1siAaVX/lUaZTQ=;
	b=rRNTJKgx8k4iOxLLvyI16pZZeU976pnSaGIi/yfUJj8GqmNKl5Rs8/IbtfcAQ0MY+xgC
	 S5Jl3YE7YSXA0AjgmNM8MBtUvoGQSM0+xVhiKZPNekIzn8UHYP/nRpI8Q5A38WUCubF7S
	 fGEVH/leY54KCHWXdkcNMTftES9b7NJTtHzKC3bZhZdLHqLXHKmty3onNmF7S1brE54E2
	 n9bYIV78hO7A6I2mPOtwiR0ICNrPVX1eGnWyF0lwwm058wKms4J6Y+tdu4G0rZeJMOip3
	 TrxLb4DjpEFIcCpf1borh2esmmPHVV2F2lzWHOifWBI9CdeYut0yQvWdPs1WTeMKXCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GCPUnKQV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CHs3feXu;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4B43606A31F
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 16:12:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4B43606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GCPUnKQV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CHs3feXu
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1ACF1238324
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 16:12:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	w6bcIumFXxRIBlAJsWLRbc54Z/HjW1siAaVX/lUaZTQ=; b=GCPUnKQVXaDm/q0R
	DtvL7AiJcDgYd3PPePrfzscUggUBSStZRM9BZx6mbQJEWP5J1iaBPma/RD4qjYY8
	eB/qytICLHgS+J0o2E5CdeppChGJPIe6xWC9KGaY60WWlAYN359/ldkvltEY0877
	3wCfNGM8UC7C69xKvXw92h4qi09r+0/uSdmYiS/3OQBm1iyRpFUPAY0tgQQPmcIb
	8DMxdTuPqDOT4ei0rmP3IYbIRUebw/jpv73WhICenN3h8yn98+oGDg1qQKvhgC91
	NkqMeNfERPWl8BSSOnmI/TDsg9bVIT8qYxnf7K3pHv8GTZjRkIC5w1yUcHIEepzC
	lSvG+g==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mjuu5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 16:12:42 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f1a52f8cd1so39599e0c.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 08:12:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797351162; x=1797955962; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=w6bcIumFXxRIBlAJsWLRbc54Z/HjW1siAaVX/lUaZTQ=;
        b=CHs3feXu3yEM3tDPcdW6UEwXQudeq/lGNZFwoNR7Eg40TvL87pykbL9Tc0APSrTpRY
         A/LXtocMCZbU2PdBG6eWsAsPUepickzqHv4SK4BXdjiaTCKdZlMXJcHCzNyc2gIXqx5n
         mjFPqq+9UU85onUcu8cQiXBnYqM5otQ/L1cCpt9S3eeEz8fwOMs5lftYFjYpl9ROCdx8
         /3042/nxpcV6hwD5O7ouL+f7RK9HP9N/lxL0B0U13hhjohf73+SC3VLysTaDYPaJt7cm
         +LOuJTzhMYd+eHVla0mF5Am8xYyiiSQ5FzUEbXdmFzI4hHQwV8pSbrvZKP4frQ52vc1j
         A1Ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797351162; x=1797955962;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=w6bcIumFXxRIBlAJsWLRbc54Z/HjW1siAaVX/lUaZTQ=;
        b=jQRNuvLxNI+ktWZUnX8JgVk2lKPwSZMsdWBnIHf56Xor25rcRKf3oxB+dRQ0gRXdpB
         iTAjjM0lifR+uYaV5oB2AkA8S9CnIqsFS3WbJurwtz5HIw+OyUfu1rDRuG+YraZO/+u2
         Delk2P11g2p7aZS05D8m4RxUGr3CHKmiztphgui6QcGRSQqJJzBAnxB7xybmmm3afN7Z
         s4JxYn7RfWMhz37lvbr3GyQq3U89z2RcxA5IJabmUp6IpQ2/+3Hbu1dA9nrCEdjF3J6h
         F7DWbHuT0Nyg35Vdlv/8mD6KaDDtipGCc76d+32Z1RO55u9aISD0evmtHbRv8DUmi1wR
         LIeA==
X-Forwarded-Encrypted: i=1; AL+hErH/kzgsNTWGaS1Bc9tybRBPvmDlRsL3lkivszA3JY5+JZPYLCo6Dd0Sl40w5uPShkh09WMewMgLGfZOquF+@vger.kernel.org
X-Gm-Message-State: AB4q+uHDVdbtDTODkBnQFN5bK4iSDGT2mnJT0zJysLEzTWiD2u1Ze4ji
	I2w0tHX/YmtrjrIO5GsDffwoM1sN/+b/oIlIfHSnPJc8g+cCOjRKizCZ8q3mSRBcO6q4WiZneu8
	bduCtADcMa5c6rcnjkGLRnSSx3cUL60hj3fG7tGeqURugUXKQDQHa1VCELAsRl3Wz8SmT
X-Gm-Gg: AZFdTZeWqKcQhfhRAFd5wHZiADVq0irfFKI252a6MHz+WfmpWzRDcl51wyZns4keNYT
	SBgTA9uN9PeH3JktzGNYAF4zZ7ZCcTGsLRSbfxCqx8+d+BjwfjrtoPsBoXS12L+PErtqv3hFgyH
	bn7iQbe+5q+meooA2CL3WI1a1GKxM9xLZZbrAJEOB84Dn5W7LU42Sog0WMDlqmT0+CLHN4WV/uA
	VgBsfJ2sp+h3XUorKqBRVpVsO0SRRqh3KtAYzODUp8qGBzn8g4mswOZb+oEiZbEP3meSGJanzVK
	JcF52nFYCbGccFLYftQ5cwYfDwFEIf+ktMBGq6Ayr2S31KvZe34D8FHhbOY3pAkdgOEHBbx1LC9
	Nwx3t9fPinOnO7h6xs4cqr7MQmBs8YxgqQV87TmGNLQNyESPraGaQlGgNgLHo4+PFhG+V314=
X-Received: by 2002:a05:6122:860d:b0:5cf:ad27:3a67 with SMTP id 71dfb90a1353d-5f1ab6ce068mr80105e0c.5.1797351162008;
        Tue, 15 Dec 2026 08:12:42 -0800 (PST)
X-Received: by 2002:a05:6122:860d:b0:5cf:ad27:3a67 with SMTP id 71dfb90a1353d-5f1ab6ce068mr80041e0c.5.1797351161491;
        Tue, 15 Dec 2026 08:12:41 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565791edb3sm79780766b.87.2026.12.15.08.12.39
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 08:12:40 -0800 (PST)
Message-ID: <14d4e897-99ef-45fa-abce-43cfd9f18621@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 17:12:38 +0100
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
Subject: Re: [PATCH] remoteproc: qcom: guard against toc_size underflow in
 qcom_minidump()
To: Juntao Hu <hujt25@mail2.sysu.edu.cn>,
        Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: linux-remoteproc@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261215155959.95913-1-hujt25@mail2.sysu.edu.cn>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215155959.95913-1-hujt25@mail2.sysu.edu.cn>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: XO8xj-mgQUcynlZ5CIXQiYrFsN5t_aSL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2NCBTYWx0ZWRfX9ryuJwNglL/Z
 /7iDtShRljF5Ebqhn0HVUnd5SDln+POp7XKt23+u+w1/BBwlFUB7iulRDIpccRq390JLfk6M7XZ
 gTkLIkZuoeSfkupyetTcjIS5khkv5hda0Eo+nz8Z7ZYwWOzgNq6B0eYMWpz/4Aa3Ihy8n3hFFl4
 OBa0PYCFl1vYIHyoR0M0kYKOvjleD4nu3jeawmicqultI76IIPeF5fTFjNj6lk6pIMmITR9Rg6d
 GHiE4rVe6DWGZ3maI7vtAO5mspGk6c2n79dPKqkEMOhE1Yqrpd8ek4Vxg9KMdmH4XNPrgv3Ige1
 hj/s6xZrQnK/y4L+LIJOPGJBbEEo/dvmorjKOU+4iet6FQQHM7Kaxd7zOvLjAoKHc4p7B+FWsEa
 9dTs7gnyzkBz7Gi+PGsagascs2emyLn/Yz+8ER2y6QdKhsWH5CWoEAuwXC+JHleyX6eCdmvmGXK
 75b8fTCETLCes2TO3OA==
X-Proofpoint-ORIG-GUID: XO8xj-mgQUcynlZ5CIXQiYrFsN5t_aSL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2NCBTYWx0ZWRfX46RrcpU+qXwJ
 uBmK73/jq67f7xWR1wE7+IB238ZwLUocdnd5HBiPyDCEZqoxnzB+M0jeoOg3vebneWfdVK6Xx70
 d5XNzYmJsprlj91WBxS2WLH+kWjMFxM=
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b2166fa cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=XE7e8kCW_PgF7xvh2ewA:9 a=QEXdDO2ut3YA:10
 a=zZCYzV9kfG8A:10 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 clxscore=1015 adultscore=0 spamscore=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150064

On 12/15/26 4:59 PM, Juntao Hu wrote:
> In qcom_minidump(), toc->status is read and num_ss is computed from
> (toc_size - offsetof(struct minidump_global_toc, subsystems)) without
> verifying that toc_size is at least
> offsetof(struct minidump_global_toc, subsystems).
> 
> If the SMEM item returned by qcom_smem_get() is smaller than the TOC
> header, the unsigned size_t subtraction underflows to a huge value,
> bypassing the subsequent minidump_id >= num_ss check and causing an
> out-of-bounds read on toc->subsystems[minidump_id].
> 
> Reject SMEM items smaller than offsetof(struct minidump_global_toc,
> subsystems) before accessing toc->status or computing num_ss.
> 
> Fixes: 743cfae79d24 ("remoteproc: qcom: Fix minidump out-of-bounds access on subsystems array")
> Cc: stable@vger.kernel.org
> Signed-off-by: Juntao Hu <hujt25@mail2.sysu.edu.cn>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
