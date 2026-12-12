Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797111055;
	b=pEg1pG4flkWnlfu14qjuKnf9dPjxhT/qIc0O5HQQsZZ5fBEQg3z6tx879Az/ANSws3XA
	 ygXpt9PfdV3WPflmGbxAJb2qpFYzjUc6NRz+6g5ImB6Ljx95URdIMsJRlJL/qQciQYidm
	 hJUUSHmuxfWbtPhqCopgNAynq1wjYORp23bZppw9H2GlOcE9p3EXqSBDPaQd2AAt7xQ56
	 5Go71pRQaEGKs209WpZxKiTptacXKbB7ToEBr56WCsTFyx+4rrrBQWdwp1lD7JLVwNMQ9
	 unSxYGSHB9G9UPTKW+ukR+iUPRCzLEyzgPcShRvtmA5EzpcYVHfXY57najGGdUjslwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797111055;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=7OpmNdCMmu7tlMoet4JK9rLsgE6Aq3R69IjYihC9TVQ=;
	b=KmtDmnRZhRIzJGj4Qz7nzpfHDhBBUSR99IKT8EsdUQwG+bASEZcU68GW+TMnKic0jz7z
	 youcC1fOzDiiGTe+3wJ/qf21bbwOQLLyRp4/G4/Bkk6JI5R1SL3KVEEGKd7KVPp/W/BMA
	 QNdJO6G+6cbFaaSPrBmO+ZInnqNC3mbAzYHheFxCHm6GORgMiJFzMzZtQFb/iqzkEVLPS
	 jQeGLVih2JIvTEY4oLU4C5bTMBldj6wGc/yjw5ceXOtzCHyGT/fGbLnx3wCyxQcQeNo8g
	 Z48mZl51G3FpUHK+rq4Ye+2dlNVPCAF1xMkvqKqchLuBquIZkTQ5RoN0PEa7r+VxK8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=g0oE62ha;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f7IohLfr;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B995D606A325
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 21:30:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B995D606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=g0oE62ha;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f7IohLfr
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BCIbMGU830287
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 21:30:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7OpmNdCMmu7tlMoet4JK9rLsgE6Aq3R69IjYihC9TVQ=; b=g0oE62haiSoG/hUb
	C0dI4Ty3gsBO+dL6WiNWLS5cqNzwnaQkRAQPYj9lhLHibSSEe/CqPoKKe/4IWkVb
	t4mpH50qGfDYNOwEzkoAVJfEQ00eZaAzfm+lrQvl9xUK2LU9e7e9DlurWauqYy/Y
	UY7MdTKm8XMn6v72i9tJFf6YPmm8rFHHlL42Fy5EQqIjJ8gCydcTudOq6xUm732X
	yUQVHB754hA/X6c8j7uxFp5FyN/0d+NoQfeBNDVvWSwfkmXOsyGjvGaIakSx/wxO
	MjlQ5/YZ0rugCeNoyBbxgwLS+9ogkmMe9kRj5jTsulIm9SXQqvLIO058wn7x5QVB
	VZ9DkQ==
Received: from mail-dl1-f70.google.com (mail-dl1-f70.google.com [74.125.82.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfh9h9f-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 21:30:53 +0000 (GMT)
Received: by mail-dl1-f70.google.com with SMTP id a92af1059eb24-1b5d5f0e191so1508738c88.0
        for <linux-arm-msm@vger.kernel.org>; Sat, 12 Dec 2026 13:30:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797111052; x=1797715852; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7OpmNdCMmu7tlMoet4JK9rLsgE6Aq3R69IjYihC9TVQ=;
        b=f7IohLfrNTRo2NzUoX+OyBrKU7gs2Bgj+mkhU8d50YsCPnt0pZ9QAThZQn9VXKPj5x
         Ae9V+kXRKyfeB0HQKAYQTfM0yPZP9yBufaScldgA4eRH8JP7mrU2lBsBCUwMGGbWVbg3
         QM8q+GiNi2ds0okaEFPwgNqCoa0eBo/8c0ljTew9EJkbVd7JDCNl3Z5epGve2BC0q0r/
         1CgzShF1BN8fW4eYlEWbct4OKX8QItUGB6/FmXBsMgLRUa5d83NoV6HP4a41w5HUTj61
         9eU79uE2OwbTxDBEWOES+kiX0ZKmRK2MLo9xgmMk/8it7fj0H/kqHZ6LoYprwc5FKmxM
         QtGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797111052; x=1797715852;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7OpmNdCMmu7tlMoet4JK9rLsgE6Aq3R69IjYihC9TVQ=;
        b=r7t27k0Ouj7GjWspAR1u4jn5dZSOQkd44LqVGtebolDZPHw2A3LqARXGgGXu6ufUvP
         luhIg0Q3DlcCf4kE/tOoVI9sHor+NJjTilypW5F9+MbyOTFzNNSAtSuGiQtO2NADwB02
         Jkb4KvO3Ee6I3SBE+VSRyaO6vySR9t+Kw5J8csw/Xktia37B2aKIhT3jnNmqSu91XRG+
         trd5mGZhP3NEEUSzMIvqfcKh7/d/24urikhQZhxEOs8HmLRXRU7a1ljvJiQ0ni6Bt6Gy
         wuQRmFg3Qn/oJeJJtiGV4/tc1T50xSK5aeoP5fTTMzQcBX78ZPwBbEN4zI9VaXGNEuPM
         Ov0A==
X-Forwarded-Encrypted: i=1; AL+hErF/7Cx/1uz4BbalL9do2y9m9MSlqmdHBXcC1aP5U4CEXi2EAxQsM8HH+rliaHizWngHIdrhMueYVd+lnh7x@vger.kernel.org
X-Gm-Message-State: APuU4Z/HHGoj6i2m5rY0pdWs6IzKqBvuQnNkOjXQplaW59qPZ9cW75N5
	BQMH9Ei7FJQ+kUeMnYpQ9xEDPkcuBW0gM/qCGTnzRDGBhtLWeTvZsrGf+YPrXjVNMXwYeYCHXxs
	NjuC100zmPQKiV8tQsNoMjI46pPn/eyk45Ot2gPj85IGxGPmH+Meof0DbMapSJ9FOiMTgt0cvcp
	Lh
X-Gm-Gg: AZFdTZeRdXb3ldIZGNmEsWw/gIcvl4dvfQ2RsvT47NdynCm2CSVZcZKdApDtVxg34uy
	J/PvDiFW7Xqh2KNyUtYRvlDCgH7HMH2JHqiSDKL51bYI3HFD0W4GeOiFhLrbHKOC4aAWh2Rqke8
	idDC2mobDrwUsG+R7VqUAQ5OLnfbn4f49mHtWBbejMIIaas8nSPaNqtdkP/A1KLYYo3Kw8L8FXh
	AHwuWoyqSF0B4cxc/oNL8e20pOwQlc1MUEo8bfEcYNj63U/YXuviYUWHtC1mmLT0u4RTqNeSFp9
	w6KTzdFl/wHRs96w5DO1OCIyHQFthpLuedF6hG9cvxyDtplpRKPKyHbeci774m6fOxZpe3I5x4R
	yuRtHDByt7HN7tYC8QErvXWtX+LKCjO6nHrDkr2y9ra46utY/vq4n/xHQP9cDkvkulaz2lsW9o/
	tFHlWbbEvKKbQ2nSgk0LHMUzM=
X-Received: by 2002:a05:7022:b198:20b0:143:3c9f:10a6 with SMTP id a92af1059eb24-1b621a3cd69mr1702378c88.4.1797111052521;
        Sat, 12 Dec 2026 13:30:52 -0800 (PST)
X-Received: by 2002:a05:7022:b198:20b0:143:3c9f:10a6 with SMTP id a92af1059eb24-1b621a3cd69mr1702365c88.4.1797111052001;
        Sat, 12 Dec 2026 13:30:52 -0800 (PST)
Received: from [10.226.59.182] (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b62212227dsm9519486c88.4.2026.12.12.13.30.51
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 12 Dec 2026 13:30:51 -0800 (PST)
Message-ID: <a6b7ddb8-49e9-49d4-8d57-de7985258e31@oss.qualcomm.com>
Date: Sat, 12 Dec 2026 14:30:50 -0700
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
Subject: Re: [PATCH drm-misc-fixes] accel/qaic: Use
 dma_buf_{map,unmap}_attachment_unlocked()
To: Li Sheng <wirsbf@gmail.com>, carl.vanderlip@oss.qualcomm.com,
        ogabbay@kernel.org
Cc: dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261206031632.531961-1-wirsbf@gmail.com>
Content-Language: en-US
From: Jeff Hugo <jeff.hugo@oss.qualcomm.com>
In-Reply-To: <20261206031632.531961-1-wirsbf@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA4NSBTYWx0ZWRfX8ZKUXDIUEHGy
 4YDfb91KB/AJarn9nC1Mxk/KULuTzi+ofg42xEL8JHNADg3jtRk2sgDmBJOdeaOFyb1zQ4iBvaF
 55/I87mKyO79SvMzlphsfDTZCdv0jFQ+jRNIUXhtRCOwBwpkxQRva5kIzC3uhOEkEOFVkW+VIhs
 R+1N7hP1ISxxM3ADxZe62LLdTre6e0cuOKKUXaluXzDURBPgd2JcsrmyUrocVAxou2vyyv934S/
 a5f6cazuo3ZCni2nGGM4MWYRdxFz5C0fGsgpJ8k8aiEb2RSzXlM28Pi71p5kiJ6A3+D97L0MYSX
 jwokbQtMgH46nv1G9CBTIoWYWVZ5TDp0+4suyIpnBx9Ae4sxor/tpp+c8GwvAmcgY04AHH0I3KY
 APuwAGPbsqpmP7umGw746IY2cKYVnDjmEtKdUXrr6VRggQtyiIDiqgtotxaOTQqu4WWNWEX7iSI
 JMPh4ojqyT8C5oA2VYA==
X-Proofpoint-GUID: BXHGFW22V8CU_0OtZt87wl3hNZt98je0
X-Proofpoint-ORIG-GUID: BXHGFW22V8CU_0OtZt87wl3hNZt98je0
X-Authority-Analysis: v=2.4 cv=M6nYuCws c=1 sm=1 tr=0 ts=6b1dbd0d cx=c_pps
 a=SvEPeNj+VMjHSW//kvnxuw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=pNuz0br_H15m1eeQ-OUA:9 a=QEXdDO2ut3YA:10
 a=Kq8ClHjjuc5pcCNDwlU0:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA4NSBTYWx0ZWRfX6k/l/GfNkE+X
 Sv/rEYtbpswDGrpdIs3SX8Y24/UFU1el618pu2cBHGhz+XBDQekF9+in+UzEqs4l4p2v9ilGIaY
 Z7olWIh5v6pszxk4haCEXbzZRf/RbQw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 lowpriorityscore=0 malwarescore=0 adultscore=0
 spamscore=0 suspectscore=0 phishscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120085

On 12/5/2026 8:16 PM, Li Sheng wrote:
> qaic_prepare_import_bo() and qaic_unprepare_import_bo() call
> dma_buf_map_attachment() and dma_buf_unmap_attachment() without holding
> the dma_buf reservation lock. Since commit 47e982d5195d ("dma-buf: Move
> dma_buf_map_attachment() to dynamic locking specification"), both helpers
> assert dma_resv_assert_held(attach->dmabuf->resv). Calling them unlocked
> triggers lockdep warnings and risks racing with dynamic dma-buf exporters
> during buffer migration or teardown.
> 
> All callers (qaic_attach_slice_bo_ioctl(), qaic_detach_slice_bo_ioctl(),
> and release_dbc()) execute in sleepable context without holding spinlocks
> or the dma_buf reservation lock. Switch both call sites to
> dma_buf_map_attachment_unlocked() and dma_buf_unmap_attachment_unlocked().
> 
> Compile-tested only (no QAIC hardware available).
> 
> Fixes: ff13be830333 ("accel/qaic: Add datapath")
> Cc: stable@vger.kernel.org
> Signed-off-by: Li Sheng <wirsbf@gmail.com>
This is a duplicate of [PATCH v2] accel/qaic: hold dma_resv lock when 
mapping imported buffers

-Jeff
