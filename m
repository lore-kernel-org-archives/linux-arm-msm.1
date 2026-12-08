Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796768010;
	b=v0JN+ozB23Z2kYogM2lrxyeqYrLTk392za1+cUpx4vZPgXGRUw+W1k33eE7oaGR21pI6
	 itlq+rux4axFqkhQ/8dLt2TnyEuFYFzJz0YSAdSNFXQmub56QxNUwg8413WcZBI4PIM4B
	 aNtwcK++RfGpBbTOdos1qXow9at+kfaALf+Gc+4/U8DvOtLaezidA3NpvrwW8P2kKdvqZ
	 dOVUTrGb01xn+H5ww13Udth6uUydwYiOaL8NG45IyzNvXhYxOmHJXXwBriMR5wxkx9vN1
	 PVMPLxVDNSaj/gzu+yTvKPP7v3WvmH9cC+kWU6KoKnHcvKlx/fO/FPx4f+05I2XZ+DQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796768010;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=80BmPRSHt+C3V0OgKEpA8ttqC2pwxUx6KMPTSKYxsw0=;
	b=dfd+7Am+61ZWDlMhN1BoHBvF6CMT8Q9Q7TuIu92pnJY+zx6pIfXuWE2UlXf/NmzWp6n8
	 wbcUd0r0V7FZ8CTbXRaQ/lGpuTM2MEt//L+nO/NxWxs2vevo6wDRUBLFIdsHpOhtNrS9A
	 88Iv1pvIi1D6rfTQe8edwDK+grs9POlC81v3CIZ3G3xkP5swoZVEaMFn8ciGZFTosRtGJ
	 fwEaBTrHYjKlRBLyMHdLOENoEUfu59bsnVurzQglGMRVV0FAD7IbtP+EGR7/1CyvsdAJb
	 O3SoLyAcMogq4SWXsA+QfBCL5fRxWOEKrlTetI+8AiQx5RziG1RFIl/A7M7ghiPCm7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IXABxKeW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j34WUd4e;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B5BF606A31D
	for <linux-arm-msm@vger.kernel.org>; Tue,  8 Dec 2026 22:13:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B5BF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IXABxKeW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=j34WUd4e
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B8KkC3s3255875
	for <linux-arm-msm@vger.kernel.org>; Tue, 8 Dec 2026 22:13:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	80BmPRSHt+C3V0OgKEpA8ttqC2pwxUx6KMPTSKYxsw0=; b=IXABxKeWKj7xJPCr
	QA/anm1pV1d3mA0b4TVrGSq43z2faYrKHbcaTW4/u02dMrGhKtJjK01bDjvW5Ufj
	xYLhFMmZDPLEQO1cE2zNA8PTVrphiymFvPjOB1byQmt9NAAompPrTHFnBjCieo+T
	f0TB1Svf66MZ0I09+YGKewQxUcLY+/zKunr6eecZSmmJe5ByoCcxWNln1gJ/PvN3
	i2qKKf9a7BKdlPNWCcHMgpIbTDjLoi3s+e20Rshmwz7FzqqxfXJc6Tjm/yfxHQMY
	Wrv3c6kFx/Lx9oykbOg2yX/tdpgb3aRx/rtr20QUEzJFtIGnlOnm6YHj2V23NdWJ
	QcrzfA==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jedfpb9rp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 22:13:29 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-3425098ae4bso1383640eec.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 08 Dec 2026 14:13:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796768008; x=1797372808; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=80BmPRSHt+C3V0OgKEpA8ttqC2pwxUx6KMPTSKYxsw0=;
        b=j34WUd4ejx3sUtVAIhUJ2cmq2Qs61D+KgZhfVKRbLzk63jizORMdk3WpxP8Oq3F4nX
         KF5mfds/LpvBgz1iJaOiDKnvDd9MGZor6f23VwC/bM+IiYmtQ9jsGrT/qnO9Vg69SxHj
         uaCuNh9ODLm9ioA0BXSpLHZQcSQaKBMtueX0xMelrxPnU4G8rRsTImtu5R2UUMS4UJoh
         MYEjYXlO23pSTh7uy1PthpmCuB0AaCuCX7DKxnK0vxAilEdqFdlv9zVbWL1UlQGq3zdk
         C1Qq4AjjSaWQ0zTy/F3tuVZZPoynYuYR8nud4VfwBkqc1bV6Sgk5J6DEMcwrDbqfJ96P
         SluA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796768008; x=1797372808;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=80BmPRSHt+C3V0OgKEpA8ttqC2pwxUx6KMPTSKYxsw0=;
        b=VbJa3D6B6roNekt6lzocMNKoLf9XaqkQKYqyfoKdGectgbxFgqIkPBJAo0Djs6DDSM
         oXuhXnQh8CXUFbX5CL1mASsFsG1Yne7c+gRrFMpdPZIFKvBoSBygt7pykgzNYZphH+Td
         G0GNep3TvsddiujeH2XT6fyB5N3KLZx7ICntcO4BnDRM0kIgSfElhG528NKF/6RDpsnj
         RsuaVs53xPCbzgRUtnRd3rw/RCO72byzRsdqArbsZPaG14Bp62LEpniIr8Z95mN7i2Jz
         0iuaJOJ7A8+1Wt9QydcP7nOmYNkiNleQAU8pI0e8oVdJljeYVmyowyK1takN9CFyw6jy
         W7Lg==
X-Gm-Message-State: APuU4Z8HLLFQjO+/A5CGfDxQkDm7ZlIfSsUe+stedjVVMEtLB1X7Zp5O
	1xEo/SIDFUl/jGurukWhvNS7FhrrMXxhO5xarvG4RCJiP55sDQRUq2dErmbGM7K74maopCUbEgm
	TGP6vTotu3OYhqcBxTuNVP+R1L46/ouLXUxXyn8TynQalW7tdHmRHaVv15BGObqyS6//M
X-Gm-Gg: AZFdTZc/SZYlnYuSjPhetnsF4vl80JH0HDIAHdBXimSoHixbbNR2B+phvG9t7AM6LTD
	pqT4Lc4ykSYvH2ePVijuWGCvI3joWAiBX4dGZ74nvxzBvJUv4Ng5pQ7DsFuOxd/0uViwTIwx7Vf
	/zfnDYKQAF5p0l8k39oFNQmyKoLGc6K0kzvTxYXgFwp5E9j32i29nmiWVnA9UnxE4eFRXa8HrEy
	KB4WLHo8lVMrvfUGvD5YZluXMMwE0WArIATkfTA/XDkCSTHntRu3ZjeZ7qdSVhmOXOmLssaj55J
	nUkMrLX8RWwaN5qUC0USceeyx9V978J1ujQ6foVlg+0EngCBFBpRWlaC7gVaXi8BZ0vRfQYQP7N
	O5O+OUmWY6vNRQFe6ZOn8MxisMisqjlI9/pDdNY/PGwixc6U5uVUt9L27SEib21VXFGyHZ7I9sR
	/gtw3MRLrieTu3qWKxizvReA==
X-Received: by 2002:a05:701b:4246:10b0:1b5:ea0c:15eb with SMTP id a92af1059eb24-1b5fe83c736mr434123c88.7.1796768008285;
        Tue, 08 Dec 2026 14:13:28 -0800 (PST)
X-Received: by 2002:a05:701b:4246:10b0:1b5:ea0c:15eb with SMTP id a92af1059eb24-1b5fe83c736mr434100c88.7.1796768007687;
        Tue, 08 Dec 2026 14:13:27 -0800 (PST)
Received: from [10.226.59.182] (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe5a16ccsm1654376c88.2.2026.12.08.14.13.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 14:13:27 -0800 (PST)
Message-ID: <6965fe1c-1d50-45e2-9022-8c71cef53a25@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 15:13:26 -0700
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
Subject: Re: [PATCH] accel/qaic: Free the DBC buffer on management transfer
 errors
To: Haoxiang Li <haoxiang_li2024@163.com>, carl.vanderlip@oss.qualcomm.com,
        ogabbay@kernel.org, jacek.lawrynowicz@linux.intel.com,
        quic_pkanojiy@quicinc.com
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org
References: <20261128093322.1217738-1-haoxiang_li2024@163.com>
Content-Language: en-US
From: Jeff Hugo <jeff.hugo@oss.qualcomm.com>
In-Reply-To: <20261128093322.1217738-1-haoxiang_li2024@163.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDA4MSBTYWx0ZWRfX9VZEsHDYiFOR
 GyDId1Pb2OXcS6Eg97T6Ry2eGbglFn++Nw7UqZVIYgZXrTyjA1L1LNI9aGZnXwIQZmFHsFm5Mke
 f54NzaxtSj95R5H9trdO/h3QLKvzlvw=
X-Proofpoint-GUID: CEXzO4f8OnqavFPk7B3JgdhPNhuGYyh9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDA4MSBTYWx0ZWRfX6+czHJZbA+pR
 ZSDFMJnRIYWALLMhUZFVFDBcqHdgBqv3w6qdaJsgN+MbhTJhIlrfhBS/ddkjgjChfphOYodGcjI
 yeOCw4txq3BrtAALV3lOkVOfDaFTp5xNBLF1sCW2OzUCGn14SkzlC85T+IyUZcBuvSNvjA2+0c3
 M1bGEhiz6NeZd3Kh2bZSG20e/ZsZOTkPzbO5e44F3elALRKwacihG4mdkRTwpPTJlKX+ipR2AKD
 XF/4SqJ6qv815kIlgbPJra0uL0dcPh+cD49thZNrqQft2YcXAfkAuZvpKhphmBwvy8YA/7g9Hy+
 TM3zeU2OG9b0Nb8c90FDpue/rmIC2N2QHm1tMvwTmIrQenCREC2rmzu1XSaDSAEwFQ/ybITZBT1
 eFho6GzIT3zt6+jGWPLJLHJEvfUzRAowPRJK4lVBhUXNDdQAZ+sxp3ixd7RAp0Twieax72wY61x
 wm33H+aNJbNeG6Z9WZA==
X-Proofpoint-ORIG-GUID: CEXzO4f8OnqavFPk7B3JgdhPNhuGYyh9
X-Authority-Analysis: v=2.4 cv=CLG/zhrD c=1 sm=1 tr=0 ts=6b188109 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=Byx-y9mGAAAA:8 a=EUspDBNiAAAA:8 a=xihAb1blScg7nVjYJ3oA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-08_04,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 bulkscore=0 adultscore=0 suspectscore=0
 impostorscore=0 spamscore=0 malwarescore=0 priorityscore=1501 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080081

On 11/28/2026 2:33 AM, Haoxiang Li wrote:
> encode_message() may allocate a buffer in encode_activate(). The
> buffer should be freed if something fails later in qaic_manage_msg_xfer().
> Add free_dbc_buf() under label lock_failed to do so and retain it
> on success for here because the buffer should not be freed if no
> failure.
> 
> Fixes: 129776ac2e38 ("accel/qaic: Add control path")
> Signed-off-by: Haoxiang Li <haoxiang_li2024@163.com>
Reviewed-by: Jeff Hugo <jeff.hugo@oss.qualcomm.com>
