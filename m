Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797922483;
	b=3/qACLi7gRhzkScLQaSJ8aEczVMEoU0aRsvjxqmQSWRerthw1JgF/Ek3P6zlz4KEQJai
	 cyNUCjaTS3uwbLCORwI9hYu87cDS565UnuToP5b7ep05f2o70SHru1ql0onXifmZb/b6v
	 APybG6cbQwBSE3DU4hmUBsVZKYpyFpCNqkSWzfSMAO2O0c/Krz0Av02dV4+K2SL4AjKo9
	 G2GFOVsmntxWprIS/ggeWCgxzpfU5zKwfhUQEEPplfrlQAggLwKTWudDlAG9Uwctg24cG
	 P5at+96mDagUzb0VK50LgQy39K03rF/rI3AxZtw8vvxH5vRiMBd8X+J1gIcyqzgKT0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797922483;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=2nOkczg1k/XxLcpu0r6nrrEZzc9HAPuqgOfDeWIPNNg=;
	b=fzaBJh9S//PBfHo7Mf+LmttBacrFRqIRHGJ6JgjLtEv0XhshF5AI2DbQnDC6jLw9tAFj
	 xjGxsh0tzaBrZUlbBMNz1j3R3vW5VDe55Z5DzySYAxNiSyO7f2tGg8+lZTALCD6DqDxY8
	 ztThjqwGtGzvmOuIJj69shDYFAWl0N2CLe0ggEDyCLN7CIWN8Hv482VbWNrCNfHXzqILN
	 u3ngTUlGW1FC99oVYLxOCSjUdOgo45foYSUZ9TOWz+Q4BJfLR/kWdZCbUuGVuexB3/QSx
	 BOv1GtRssdJaH5ctUTJo+YAkILSPY37NfvMYhQ9NmFzgMiU/IM3dJgUXMU3F5PQ3UIA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OwKXRYNX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PhVnFjlt;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93BFF606A333
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 06:54:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93BFF606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OwKXRYNX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PhVnFjlt
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM5VBS83700069
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 06:54:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	2nOkczg1k/XxLcpu0r6nrrEZzc9HAPuqgOfDeWIPNNg=; b=OwKXRYNXo+LLc9k3
	0QBrhokxYV/nBOQvh0g+Xfk/QoaNPPQYUMinvzSp3ypNvXMtZpq//faneKzNC26H
	0EutoqyIsa3bo5+RdYPVzbMo96gHuXB3Db4kVmpZtDSnXK04daw50hPFtICyaMP5
	7/O60RNd6y2teMhdCe3zXyTnVkBN6HHN8TIEcKaL4+rPNGOxj242WCApzoJyD61j
	21ZBHcoZN2nVLniw5iunw24r8KUSpIUveRySPfVfJDLTC7vdLJYYHx0sGUr6kTwD
	Qg0BHewQbLq0oLyNdxW3GSYgzVboZXti7enVDDh93jIqWxxWrltlM49MGlPW7zpI
	CRL18g==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jq63pk4nu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 22 Dec 2026 06:54:41 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8f2299aeab4so291703b3a.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 21 Dec 2026 22:54:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797922481; x=1798527281; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2nOkczg1k/XxLcpu0r6nrrEZzc9HAPuqgOfDeWIPNNg=;
        b=PhVnFjltrwtGkyQ8w492K3VMkzbnOH7L73UtGLsUvlW6ItmrWRkK8s9NZ4rnTkSDAZ
         is6e3R0QiILoA7+D5hfH/0//ujofQUYDL1wloDscYCQgsrsg9/0OFf0ShUv+kkxwuixz
         Nt+P5A5yNCLY6swxecJnptVgZauLnWS9rNl9gD1PpIBykS5jlLM51BpucFn6PfYFcj2z
         8wMYJLnZMGF+Fbj1p2aeWGYOFlng0Mh8nXFcU9RAbP09gHTG96aj7NueK889zON79wTs
         7PNCAzcyq4zUlv+xqBXvyBnaO5dcQX5KFZO0NTYgQrIOjCDEmZoeLQ2uxgSyaNRxg+XZ
         q4ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797922481; x=1798527281;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=2nOkczg1k/XxLcpu0r6nrrEZzc9HAPuqgOfDeWIPNNg=;
        b=xtqkEFJe0dxi46/4cXcXqPSAUwA+WSbEe1hgyl5yT9gUmc91BfxdFOOIcfhEh8grq7
         jm845gcieNNMOJfzONizufrgzE1owTFtcDRLCFwE8XbsNGq/aH6uVF2BrFfE6rVFUUMU
         lwM9H4NUHZP3VNWiuuGxn8GfwtOOaU0rgpBA9Bc4mJndwfoMZKY+aGJFQQnZqyRKEYrc
         N98/w74g/fDNRlNB6hdIbfGbdzU2oQXo8IZFQyGaEcvlInbPUDSTXgo9lfIWMpQeiM3S
         w4O+injMxT1g2vP5dOw5EEZ5+YI8MizUBhKVyx/J0oBy12URhBYvKeptrcRVxZm0txbG
         CCUw==
X-Forwarded-Encrypted: i=1; AL+hErGojhP7SipPAnDzmsLnhpauF3Pm4KU4/xZnx0Q3B0m39VSx4FlYjLl8USvkZ7Zm5sS8UMT5PWCT4lQW+fWs@vger.kernel.org
X-Gm-Message-State: AB4q+uHGXs9g4KNx+hkj7gf3pRm2k+xlP0HEWu87+McHZnU4bEMmTKv9
	yNvBt0q3/2SWaj/u9iX4fpR68vw6B/F6sNgnvfYz0CJfCcK2wuhvu3kTpShS113bhLPejHFnKVX
	pVlsdUA81l62hw9+JJGkv2OK8B3QGUh9FDX9Rybu3IdkQbysAPiCeVV19AbrObMhwa1u7
X-Gm-Gg: AZFdTZcZO4WwdQb/XDWPDGRadqTRBFZrlrUL93UkFR7E8nduDOASTMu0QaVLLqe4G/I
	659bA643hKSwj8mPRrrdpkbbn8cfdAapRms4OaIA+J6g0M1P6Iwqm/EIZYWG7H+WSDsjL3tCwcw
	kOwIEmPqJDOBKbh4rXSiVRwMDrOFYGnoRh74wjjrCrYrdMXI6vc6tTkhA6oOM7mVxbg9cBsVlfw
	d9Y8ySSvHtmxRqQLiwyAk9lJ507RvFGvazwX8xmGo5oiDpFEHbLi7W5vgDSBoRkGtY6q8T4kYzR
	ZFHoPizw4mGp46FtJj1rA8C+jkJP62tcrPx8XABDY35pWexHySo8YxHqgsmcGS2LiPEELy+nr3w
	c/2SEsXq+mXJJ8sXnNxe38i6NOc6B8c0gtOSMYfBpUQavJlG9NSPJc3QKbWqv4gUa1T0JQ8VIRL
	XEE31X9/3KsHCcnw8=
X-Received: by 2002:a17:903:2284:b0:2f0:4e5d:ff9a with SMTP id d9443c01a7336-2f772373a6cmr8975415ad.55.1797922481180;
        Mon, 21 Dec 2026 22:54:41 -0800 (PST)
X-Received: by 2002:a17:903:2284:b0:2f0:4e5d:ff9a with SMTP id d9443c01a7336-2f772373a6cmr8975335ad.55.1797922480744;
        Mon, 21 Dec 2026 22:54:40 -0800 (PST)
Received: from hu-gouravk-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a52c7ebsm62320845ad.73.2026.12.21.22.54.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 22:54:40 -0800 (PST)
From: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 12:24:19 +0530
Subject: [PATCH v2 1/5] media: iris: Tear the core down when the firmware
 does not become ready
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-iris-core-open-error-fixes-v2-1-b07d9f17564c@oss.qualcomm.com>
References: <20261222-iris-core-open-error-fixes-v2-0-b07d9f17564c@oss.qualcomm.com>
In-Reply-To: <20261222-iris-core-open-error-fixes-v2-0-b07d9f17564c@oss.qualcomm.com>
To: Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Stefan Schmidt <stefan.schmidt@linaro.org>,
        Hans Verkuil <hverkuil@kernel.org>,
        Vedang Nagar <quic_vnagar@quicinc.com>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Gourav Kumar <gourav.kumar@oss.qualcomm.com>, stable@vger.kernel.org,
        Deepa Madivalara <deepa.madivalara@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797922469; l=1538;
 i=gourav.kumar@oss.qualcomm.com; s=20260921; h=from:subject:message-id;
 bh=rntz9XPxOEhnvJzo6tkTWSCNOj5fMwY34CNBW6TbQpw=;
 b=8kUOBTQll7QdHt+x5kdvUekM1nqKMVpgvc/bZ6GlvSwWO9rK5oTk+GMvGt/AFMCz5EUhITg7i
 lBf9A3c3zaDD9go/5fMAjd3UcfmOoJTrtbZKhOPQoVDkjhtnckFhSL/
X-Developer-Key: i=gourav.kumar@oss.qualcomm.com; a=ed25519;
 pk=pp/OfJjGYucjyEYKqArAaVDesbfWZ44Dom+QtAdDZ8E=
X-Authority-Analysis: v=2.4 cv=Su0Fe/O0 c=1 sm=1 tr=0 ts=6b2a1eb1 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=XJtRj4mt7WzImJDa:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=hDhgF2QBNJwIqAGDDbcA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfX2jRbja2mjvF4
 OoBNTBfCpgqu7d0xJMQiLumS7nAQ1CEBl0rZWl7nhOMasg++bk4QDgpanycBhwDmzDn9a5S/fNO
 wLc+GGdtQWbTX5GLTF7rLaqlKepe8bc=
X-Proofpoint-GUID: OrdN5AHh-vit_54M_7lIex87wOcyMghh
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxNyBTYWx0ZWRfX/ryWLqpuQF5N
 FdRPU5+I5z0ilCVDbVlvDSAaGmtIZDdoDF5oOCWeBAUqtNDnIKtvef5wDQMO5akEHbchmIeyaY2
 q9Zkj8QM7wAR8O29YMyrC0idiiGfgCnIX2zSzw/qKHqkhKRMbAQmOzHtcajj3IOW9L5u9LtiDoi
 5a8HDZx+MXBfkCv2jjAwHFVB/QL2v5ZfALcSZcFfLbRfwOSbnQYt0L5AslhWk1+77b8RNcI08sH
 CD+k1N1Ox6SfyhURoWotJB2U1bz8ColsrPffDGsikMktayGaccvoNKDC6LqwmTW5Qa6Ze21dRWZ
 wVTybfv99gFoNxlhpjIw0FV4QtLh1RUK6ISLxgJmOA3QqvHYsKxwpMPVm1wY8mRw6kUoNgBp5tt
 4tZWHcqAPLm38OaZK7DX7ORLHbINg253kUfv8/U4HiRCRFyBz3pp00YwP103XcbMTR1DD0IsyLH
 lZ0ec0dK0K6UMqBVEfQ==
X-Proofpoint-ORIG-GUID: OrdN5AHh-vit_54M_7lIex87wOcyMghh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 phishscore=0 suspectscore=0
 lowpriorityscore=0 spamscore=0 clxscore=1015 bulkscore=0 impostorscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220017

If the firmware does not report ready in time, core init returns an
error but leaves the core powered, with the firmware loaded and the
queues allocated, and the state set to error. The next open only resets
the state, and the one after that repeats the whole initialisation on
top of the old one. The queue DMA buffers are leaked, clocks and power
domains are enabled twice, and the firmware is loaded again while it is
still running.

Deinitialise the core when the wait fails. This powers off the VPU,
unloads the firmware and frees the queues, so that the next open starts
from a clean state.

Cc: stable@vger.kernel.org
Fixes: fb583a214337 ("media: iris: introduce host firmware interface with necessary hooks")
Signed-off-by: Gourav Kumar <gourav.kumar@oss.qualcomm.com>
Reviewed-by: Deepa Madivalara <deepa.madivalara@oss.qualcomm.com>
---
 drivers/media/platform/qcom/iris/iris_core.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/media/platform/qcom/iris/iris_core.c b/drivers/media/platform/qcom/iris/iris_core.c
index d558475986ff0..e9b2c11f255ff 100644
--- a/drivers/media/platform/qcom/iris/iris_core.c
+++ b/drivers/media/platform/qcom/iris/iris_core.c
@@ -98,7 +98,11 @@ int iris_core_init(struct iris_core *core)
 
 	mutex_unlock(&core->lock);
 
-	return iris_wait_for_system_response(core);
+	ret = iris_wait_for_system_response(core);
+	if (ret)
+		iris_core_deinit(core);
+
+	return ret;
 
 error_unload_fw:
 	iris_fw_unload(core);

-- 
2.34.1

