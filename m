Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797645020;
	b=goL9dOd+D7fRxWueRgRs9acIwYTWJ2a0XjhfQWU75FCxcwadfLeU+stn+uqCzwEs5Za0
	 Jo1JA/NpkPnHBi5IpNGDXG5ys1wLOTd5CYlOdjxCSgXlgKM8LLJztbGLVKCYVOyE2eRAb
	 laDI5dywwEMDeN2kB3Yw9p3oHuThb3e9QluDbLimDiziA+EgZXxQnyD6/bCHuS44FuJNy
	 8TaJHGZ573ng5HOIvQ5WiuPYo3+Wv1EtpTXHoxBdmOavRPGGFZ1xCqAQwcBsEU+J65KT/
	 wKJwdKHwK3jV+1d7+tMAkLwjQhxybR9OjEOLhkZZcrhNQ+pkYgd5j397o/PvctogSUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797645020;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=2x8x34+yShXs1Cf8lEcN+YO3/pHJHlHOESNAwhHGDt0=;
	b=Lrw4WnmKY51xTGxyN9gclxOOAm5AK6DJfMvqWmYdmn/MQOs1ixTDfNL1dtnkCzcY8gjG
	 zkXA2lqzCZrHJkTDCyrVa9m4x2jTiQYIuJYfJYKiW0tUegHeqZm4zrErUIki4eUMtixrA
	 EW1YUrAx8w8zo/CZx2w+azh9EverDZGHuDJ7X8E/qJS50Us/hLlcetLHlyNhF06lNq20R
	 4Lgoxll3piitxwd17wcFNf7Wfldddn/ipa8FStolDqa2pK8hQtHQIKa7prfKIjDx6C6iJ
	 CElh8xY7hWVAVrI0H8VWWUyVgeGU+MZoA0As0w6oUV4c5kdTbFnKfTjYrqgffJc4fXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I4mmCQlz;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jzh38p5T;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFD87606A332
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 01:50:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CFD87606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I4mmCQlz;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jzh38p5T
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BINQvp0012859
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 01:50:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2x8x34+yShXs1Cf8lEcN+YO3/pHJHlHOESNAwhHGDt0=; b=I4mmCQlzqW62EoJt
	O30A2Iu65JsI0QRp9ZhWWWgLyNHVExLJp/+UfNFFpF3V5b3Fn3lrDU5ml9VwxDi+
	pU4gnRtfj4yEyCO0EC2mof/K5IysD8ranX2T1yLZgToe/zY/oHReqaDEcHRVwVZg
	ODC6Nz0xRQxyi/kWBVTO5hvHY7f3/wFloBJX77B6ho8FCWxlOKos5x81NVhPDC5s
	zM83sEs+AGOENuPHnEzpPQWrtZbUjknD51NoQ0bF21fX0CtYl9p8JCGUNjXKs3n8
	vfrKUDaVAMN5aZ4hlzWY1tIalopzyhFqC/qIZ8TPfgHJ9aeKpHac9WJdsDcNR3Jl
	WZPK8w==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn8hf1meq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 19 Dec 2026 01:50:18 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38a3b2cd6aaso7343840eec.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 17:50:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797645017; x=1798249817; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2x8x34+yShXs1Cf8lEcN+YO3/pHJHlHOESNAwhHGDt0=;
        b=jzh38p5Tcngo6qJwcfiHD9+jvw7oFLC4eSzNQgYoCBoQrAbMCXjhTyzAtnkzaFzZ5R
         miZPdC2yVhytS/UGO+Pp4lrMKioQMcfk98xT8+5PpgmHR+ORLbI6cgxtN3VvUMcB6IxX
         Zyhi/hrWxtzaJNk8V9UT1cEBy9CAh5xw+xkiQD4F+xwXnzhKemFADhv2/mlGnC7TE+Ue
         XyBbdtqLp9tVVDftpS1jwIe23G9Nw//jZCoVlnIIhde0dZY+YB0/zH8wNqA2I15st17P
         FwRzCiq9HzH7uEBeSMyfQQAhUpAyLzsfxdTmYHX22sD5OmNjgiwfiW9LXILZoVh0MbBo
         OcMg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797645017; x=1798249817;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2x8x34+yShXs1Cf8lEcN+YO3/pHJHlHOESNAwhHGDt0=;
        b=bzx2WxqsQ9HZjqTbu0IK6us7lzqKRze7ehLePntYub2zBeepBITNyQMA5wjtn4/nli
         PMWUej0KxXEr4UkYIXdJ4itL4HumOnfxEy6dfYL7YKOPyo06B6+Eksuv4tUp0MkLVjxi
         vOX2xdTTjKYWfoJHRk1q8wbrlmPoXSvHpQMpjdNMRdwIYeUOU2bEObxwCkI4yLsVsh+6
         4n90IoxVSxWxh7qqf/PEVXjjUuNd//CjZp2G3X7R+lO0H0jZ0UrdnHI85s7gaAwrZehY
         oXKZUvvd0D5KN8mIk4VBZSi3TZ5i8HTRn4C+CjKLdF6PCHKDZzHVpfeIzhOIhy1E+5wh
         SoqQ==
X-Forwarded-Encrypted: i=1; AL+hErGaHyaHaDrcReX6BqX4On+MN5ANFUsVbDVI2ng0stQD2j+ghnLVsKLhePFh+voetspyMsovhKaoYGxoZfcv@vger.kernel.org
X-Gm-Message-State: AB4q+uEI8g7xR0VqHVg74guDyMd0IRsb43q1h7S5bpmkJFrgFf5bv657
	X/1BanWt+3EaeHnJXD77C8aekrLno0PdMDmJgB0Wt2EPxFM4mf4rqvZvnuXOp1MG9Fab+zDMvcr
	Q9JIYGbMR4xYMJJ4mHf3QoBzEB6JBsxMJqTLFs9YgTMFyaydF44EC74/Ym3vqPeMmEos7dS916j
	a5
X-Gm-Gg: AZFdTZeGJVOG18gDf6KvKRMHNlTuYRcsNVkUjD/g8DnC4NkcBewgZOCPJEZHj9rhF1c
	NxbBDxHlwao5kfKsN6Ryi9mFX2GfDO+SB3NpFkMFx+jOWh8lTbAofnWnXYBQixieIXdSRHJrc6g
	nk5qj06DiGV6S6xUCJ4iF6QUSqvOjxWoz+YjhYXA5yhyTyiU8jE0jV+MaXo3EM1HzF6Cn65DbRJ
	fSoRdPtheDyv7N7bpRXiVRx1nHEW5GN57wdttrTYDhrdztcI2GxMOwQziQkXCvEC0FiGdKRqLWH
	eAdZ+DP1qCiRcHXe42zpPibtUFPD/FowQulvyUFadLThWZ9KTgVMIRFhBK2TZ638LoLNvztxeTx
	ysZbRYcvZeuB4jSx4GXGt9zi0vlO9NVMyLJGWvtL3DrKglIuutE2VOkNVqMEwN1+6N0pIl0YwCD
	9Nr2MX9klhcLE=
X-Received: by 2002:a05:7301:2f9b:b0:387:1be3:2c1b with SMTP id 5a478bee46e88-38a9a04596dmr580765eec.15.1797645017397;
        Fri, 18 Dec 2026 17:50:17 -0800 (PST)
X-Received: by 2002:a05:7301:2f9b:b0:387:1be3:2c1b with SMTP id 5a478bee46e88-38a9a04596dmr580730eec.15.1797645016896;
        Fri, 18 Dec 2026 17:50:16 -0800 (PST)
Received: from [192.168.1.57] ([76.86.21.108])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3c3413sm992331eec.29.2026.12.18.17.50.15
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 18 Dec 2026 17:50:16 -0800 (PST)
Message-ID: <774b9178-4b73-4d42-a10c-2d7c3bac052b@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 17:50:15 -0800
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
Subject: Re: [PATCH 1/2] media: qcom: camss: vfe: Fix out-of-bounds line
 lookup in buf_done
To: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Depeng Shao <quic_depengs@quicinc.com>, Robert Foss <rfoss@kernel.org>,
        Andrey Konovalov <andrey.konovalov@linaro.org>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        Mauro Carvalho Chehab <mchehab+huawei@kernel.org>,
        stable@vger.kernel.org
References: <20261218-vfe-fix-v1-0-fc08a3869f4c@oss.qualcomm.com>
 <20261218-vfe-fix-v1-1-fc08a3869f4c@oss.qualcomm.com>
Content-Language: en-US
From: Vijay Kumar Tumati <vijay.tumati@oss.qualcomm.com>
In-Reply-To: <20261218-vfe-fix-v1-1-fc08a3869f4c@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=J7Q/fwnS c=1 sm=1 tr=0 ts=6b25e2da cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=0jxUCcn++d1AQalQnBt6jA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=iyxAlyikbCgDGXpnnHYA:9 a=QEXdDO2ut3YA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwNiBTYWx0ZWRfX4PSLe3XDh1iR
 SUc6xCnKMuG1cteChU5D3GF+Np+VsJWEdhpuRZcTlMguhEePXd9kxoNTTt9NzNCKBMx1HFpHMlb
 tvv8LPu6ljDz3Cf0Es16Edh7U2CkJWM=
X-Proofpoint-ORIG-GUID: T_mpy8Ihy84KzcBi5XYoLLR_C31iQOYX
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwNiBTYWx0ZWRfX0Y6rxVeD1Z/V
 +WZ2Jk32nDJ3CF4qyecwzeGr6xyfgSges6Ou5sCCRJo9WarrVBSrfCHXWbhtBqoa4FEF9k+go48
 FZACZDPjkxCe7diJnp5UPPVEztIH24PWYA7nku8r+7VDs0MPuLxM9Zx7EiicdpFkEevPmS1jvaQ
 YnDTDtSVo5if9Jf+fKha0FJ9D6qmYrRRU7xY3UhIA4Y1b9XVf7FMfW058uxCpFGvZ7+MyOHAKz0
 cxybJ9vp4EkuxG56o52PJgWlX0dlv/0SEa4NrFYoYC2/Z+4gA3s/haBDNls9NY7Jo1XN8D8pm4C
 gmv1vNni7lLVb6DJACQAilEp6IzjBWVr9hf2l/1AUWfH4z/GHI3U6Bv6bgtLn89yx/GfFj1L47M
 Q4+5XTZID8Pr5bpIdlMj5I7kwiY947kM4EGduGWQY0j10qfuay1NTkEUYHM3tukU98p6fRe8Rfv
 cWGCf36Ck3/5GDtbXkA==
X-Proofpoint-GUID: T_mpy8Ihy84KzcBi5XYoLLR_C31iQOYX
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 adultscore=0 clxscore=1015
 malwarescore=0 bulkscore=0 lowpriorityscore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190006

Hi Wenmeng,

On 12/18/2026 1:14 AM, Wenmeng Liu wrote:
> Hit the following crash during stream-off:
> 
> Call trace:
>   vfe_buf_done+0x238/0x270 [qcom_camss] (P)
>   camss_buf_done+0x48/0x60 [qcom_camss]
>   csid_isr+0x230/0x4e8 [qcom_camss]
>   __handle_irq_event_percpu+0x68/0x2a0
>   handle_irq_event+0x4c/0xc0
>   handle_fasteoi_irq+0xfc/0x1a8
>   handle_irq_desc+0x3c/0x68
>   generic_handle_domain_irq+0x24/0x40
>   gic_handle_irq+0x54/0x140
>   call_on_irq_stack+0x30/0x48
>   do_interrupt_handler+0x88/0x98
>   el1_interrupt+0x38/0x60
>   el1h_64_irq_handler+0x18/0x30
>   el1h_64_irq+0x70/0x78
>   cpuidle_enter_state+0x294/0x518 (P)
>   cpuidle_enter+0x3c/0x60
>   do_idle+0x158/0x2c0
>   cpu_startup_entry+0x3c/0x50
>   rest_init+0xf0/0x100
>   start_kernel+0x7c4/0x7d0
>   __primary_switched+0x88/0x98
> 
> vfe_buf_done() reads wm_output_map[wm] into "line" before taking
> vfe->output_lock, while vfe_put_output() clears wm_output_map[wm] to
> VFE_LINE_NONE under that lock on stream-off. The two aren't actually
> synchronized on this field, so a buf_done IRQ racing a stream-off can
> see -1 and index vfe->line[-1].
While the fix looks correct, the scenario described here
seems inconsistent. vfe_buf_done() already checks
wm_output_map[wm] == VFE_LINE_NONE under output_lock and bails out
before line is used. So I am just wondering how a race with stream-off 
end up dereferencing line[-1]? Perhaps, an immediate stream_on is 
happening before that check?
> 
> Move the lookup below the existing VFE_LINE_NONE check, under the lock.
> 
> Fixes: 10693fed125d ("media: qcom: camss: vfe: Move common code into vfe core")
> Cc: stable@vger.kernel.org
> Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
> ---
>   drivers/media/platform/qcom/camss/camss-vfe.c | 5 +++--
>   1 file changed, 3 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/media/platform/qcom/camss/camss-vfe.c b/drivers/media/platform/qcom/camss/camss-vfe.c
> index 3225174c063eb1b351d00d6f369c0c5c80a0b587..58fecb33fffccfde92c7459a0b569aea615b3e9c 100644
> --- a/drivers/media/platform/qcom/camss/camss-vfe.c
> +++ b/drivers/media/platform/qcom/camss/camss-vfe.c
> @@ -432,7 +432,7 @@ u32 vfe_hw_version(struct vfe_device *vfe)
>    */
>   void vfe_buf_done(struct vfe_device *vfe, int wm)
>   {
> -	struct vfe_line *line = &vfe->line[vfe->wm_output_map[wm]];
> +	struct vfe_line *line;
>   	const struct vfe_hw_ops *ops = vfe->res->hw_ops;
>   	struct camss_buffer *ready_buf;
>   	struct vfe_output *output;
> @@ -447,7 +447,8 @@ void vfe_buf_done(struct vfe_device *vfe, int wm)
>   				    "Received wm done for unmapped index\n");
>   		goto out_unlock;
>   	}
> -	output = &vfe->line[vfe->wm_output_map[wm]].output;
> +	line = &vfe->line[vfe->wm_output_map[wm]];
> +	output = &line->output;
>   
>   	ready_buf = output->buf[0];
>   	if (!ready_buf) {
> 
Thanks,
Vijay.
