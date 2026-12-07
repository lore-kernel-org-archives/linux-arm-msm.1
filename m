Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660255;
	b=YEHziM1YD6Fq1wbvY6Nle7tXtroyAgQcOZZo1M/9/LoDM8oVV7VCeCiLHoG5V1pHkVvn
	 rq7CRBXbOvQinLJKSNVSHMp0mOGYzJ4/d7yLVRu2ImnIu5MU+SQY2P5ZSGE4EMgvraQ8p
	 qj30eFeN8pRZHiFMDMDWtt2uXKVdN0ErGvZCgQG0N9uJrLPYkLRL7jSpDc/MEQxlU2iOP
	 MzquM2ym/tWH0cCF4pkq2fdSb+0px5kRR8VCCeb15lEfu5AiVS+2bdgGHgSka6nqdTeA8
	 KPPymypzcogVF2HQ5C/UptZ3XvItavhH6oAI655PwpOEOlhMCkNeodH9WOMhA73L0tQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660255;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=665bJR9PzomvXhAjnF0sZCBjVH78KEs3r7Vt+IBJAMs=;
	b=toL99kkmL7cRDp/Hbb4BqRNktr4CpvbN2781DneiyTnU1DAB48bhZjzscnx6QRv6ybWD
	 Ie6AZF7cK8pvW5SiMkG3u6e+WK8h1fE1xeJpT6374NF3mzwDZQ23KUxXW2zKLOVX9pqFQ
	 Ll2JykGq0XVxFA9XAljh49sRdY6kG8TlzHCFncVUG1kVJA5hVSoFeJNBf0dNGVPasGRga
	 m2/BXg4cLEF/WNJ+jE1YbByJz0+WpolFOH4LfzCPdZZIiJ9BIqf49rAKM+EmtZAInRCco
	 tciu3Y9eSGRbee4nYJaA2s+Vjfq0oMI43DSI2vq6Al0WiB4XGE49tM1cbbMV+R1I4Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f21Zjugm;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J7Ql+DWd;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89987606A69D
	for <linux-arm-msm@vger.kernel.org>; Mon,  7 Dec 2026 16:17:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89987606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=f21Zjugm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J7Ql+DWd
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7FXW3j1524300
	for <linux-arm-msm@vger.kernel.org>; Mon, 7 Dec 2026 16:17:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	665bJR9PzomvXhAjnF0sZCBjVH78KEs3r7Vt+IBJAMs=; b=f21Zjugm8IpFOYvP
	rMxOp2e3z6esPk/kPPesmKD5f1XGUzESz+sQ1D6+OY12TPcaOxaYE6YJo60UBlSA
	0NeCyTALlsSxdS787fURpQu7Tmpf3i4/34ltxAHQ+xNvVASCgU7JLOkrGgUIeID3
	9m4AY3yRGvZ6ZGirhWLKJLhkM4JNAgEbEwuAKfix76FRd/Dvepo0YkFTa163n2aA
	Vst1jtcEbwvjJyTwD2vbFtUYIvZ8l4ZDRiucJZTC309820h5BPegQfTPq+GfD8XR
	haI3jw+Jb/lanVTbRsuXXAJxqus7kmI7IV0f6BPvO577rX5EkeFCqUzSqncBo9Fx
	NQMHaw==
Received: from mail-yw1-f197.google.com (mail-yw1-f197.google.com [209.85.128.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdqt9jg1e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 16:17:33 +0000 (GMT)
Received: by mail-yw1-f197.google.com with SMTP id 00721157ae682-836c416b236so50218277b3.0
        for <linux-arm-msm@vger.kernel.org>; Mon, 07 Dec 2026 08:17:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796660253; x=1797265053; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=665bJR9PzomvXhAjnF0sZCBjVH78KEs3r7Vt+IBJAMs=;
        b=J7Ql+DWdEysxf740ZcP++L48QcKC1wWv2MgG0lbfVDnh7ABzOTHzlAblqd4s0ZUKqA
         9ybOaTaNdBxt2YGoAI2fBiPANknA2bh4LO855r8fATwnK7etC5QmIG/U70TwLTw5iA/x
         unZZEypW4W9WreropfSEmsbAtJoUhmfR87ON9WCAX0RsaXr0Mc0KgrmXtIzIGdNi48uu
         ppAJ5RokkHUw5/Cdqx0dB+B2OU+UvQBDt2p1mlFUFn2+dvCeCbPMCRm+C6h1IOuGV6AC
         bRPm5Zy9TXHa6ibR5ixrSt4MWnHBS++2wPmMjJT1HDO2QIqXOQdvMp/tZqmUfRA1kjHs
         34QQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796660253; x=1797265053;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=665bJR9PzomvXhAjnF0sZCBjVH78KEs3r7Vt+IBJAMs=;
        b=zrRh/8TB/GpDj7YVY+y6SndMYLQHxIvepdBP3skUQ6Mt1LSxsnSXt3irxuycvl6JsX
         GcahFGZ4yVtQS4oOjXutLZPhCJx/fzABsKrd8h9X1aCWfGNKhXOGE4rBRmmnw8H7QfyF
         rtjAuQ6DYCSNxW/70xgrxYgaDOSeq5oLsyhBFliGljLFX+SOjvmUp6G4kTsXcVKY2IJp
         q2MSwP7506a4rQ0u95GQOGCjuj2SN0zV/PHsP06f1iOU3es1MTPh9fuJrIK7mWiU6L7n
         qQkaCwbQBVmHdCaDlcHeHogAv+fiBBeSWf3197awG3C7DVSEbQTSmhoVhr2KZMFfXEeP
         Eq8A==
X-Forwarded-Encrypted: i=1; AL+hErGSuuKLdC2CUXXZHeL/gSn5MToKA9t2zmUxqt+fZ5i8KQBBA3kbkW2OCIv6+hpktuMeG+E+vVfC/2apwqlR@vger.kernel.org
X-Gm-Message-State: AB4q+uErDw/g52YhlZac8PbhJaY3FV7ir03AZuoWxiVR9l7eO8cqAVSE
	SQwSTbj8qbqJFbLXM0u9S6GrOcdGGffBQa/mtMK6mscRpwjg0Qx/1CUoiGjvZU6udywGjpXTjpc
	jvVucCT4QqgiPqjO7b3339yokY9Z+v8sfUCUl9WFA/Rj9uF5su3ZT+JenGjCDLDFrlbeH
X-Gm-Gg: AZFdTZfZeU7YXBoM+yclVNseNWj3XaLNGiJPOsTmkRepSqrjs2VHw5vd849+0TfW+W0
	LxPhUTjKNcuL99YFoesgahLapJbsqGQp5S5+LsLWAIGm46GGgSRdDX9EBQ5i7ZaVlSvgFnPAqJo
	Yo/jI7BYB5OBJi7EOW+6Ahfl4PQ+3Q61im003beoMc2JD5IllbO+Ui6Ri1+/uQPEY814nl7Dt2U
	5vtL0nCzvufJ7TxuWRyZGKOk91htpNY2s+rWytQx7R4SaHGCeGFSgroxijb0bS5XPjFw3qIZ+G+
	abMVaS7SVcRtg/QPTHkyn+ZdETPc0EwWarHGQA7V1fo080yzlaEgvSwY8pjds0aqyLeiw1G/3rY
	LnxNPMcyDHqgq6FM1CnJW5ut96xMnFSJHQnY/ZN+TfyhDPJWMuboejhw=
X-Received: by 2002:a05:690e:1185:b0:67d:c37d:331c with SMTP id 956f58d0204a3-67f7249b3f0mr4478386d50.159.1796660252453;
        Mon, 07 Dec 2026 08:17:32 -0800 (PST)
X-Received: by 2002:a05:690e:1185:b0:67d:c37d:331c with SMTP id 956f58d0204a3-67f7249b3f0mr4478363d50.159.1796660251762;
        Mon, 07 Dec 2026 08:17:31 -0800 (PST)
Received: from [127.0.1.1] ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbea2886f6sm319068605e9.8.2026.12.07.08.17.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:17:31 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 18:17:15 +0200
Subject: [PATCH RFC 2/2] remoteproc: qcom: pas: Unbind the remote
 processors across hibernation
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
Message-Id: <20261207-b4-remoteproc-qcom-pas-hibernation-v1-2-86f0c1345aeb@oss.qualcomm.com>
References: <20261207-b4-remoteproc-qcom-pas-hibernation-v1-0-86f0c1345aeb@oss.qualcomm.com>
In-Reply-To: <20261207-b4-remoteproc-qcom-pas-hibernation-v1-0-86f0c1345aeb@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Danilo Krummrich <dakr@kernel.org>,
        Saravana Kannan <saravanak@kernel.org>, Birk Skyum <birk.skyum@pm.me>,
        driver-core@lists.linux.dev, linux-pm@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        linux-kernel@vger.kernel.org, Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=11920;
 i=abel.vesa@oss.qualcomm.com; h=from:subject:message-id;
 bh=0q87SeMKNFFOL+4NvUxYaMpqBPReS0uiF4x0/bt8cDs=;
 b=owEBbQKS/ZANAwAKARtfRMkAlRVWAcsmYgBrFtwVhyIcDoLWYcHO0sNoCZkROJyl8yUE02BKc
 jAvbmdtr3eJAjMEAAEKAB0WIQRO8+4RTnqPKsqn0bgbX0TJAJUVVgUCaxbcFQAKCRAbX0TJAJUV
 VhJpEADB5Tgrd8OYF2lLy2XCQ55JVgB39obFsLQUK25bPRBR7wWevWm+VoKN7WwzhHg/j+wTCoU
 j2H6ITJk6Oqs8cccD+Kq5Aebnegs1z09x70M1tWJNV9Ual0bnUi3lCCApPCDW4CyBvs6L8ytOmR
 8ZUnpF7Oi3CA/rCmQ3WdaFUCwSLU5K3jI5ovA6Os22uLQ/FLsNzgKy5fTeLZgilbqNEhd/RMmOG
 /Ojd5f2k9En3X3Q/M8Vx7nK/y+du+uJNjgyCkvohi1F/0NQO9R579RXACT2jZd30zNJFxBk9V5+
 hSekmsW6M7AxdsoIWhHqOckfJStT0rsa1mofbuwU65CMz/sBX4mdgO8DyYzoeKKZepZKWuz+Kkl
 QINd5thY2ROnJ2J4+URxIp/hfHF770KS6y9/9D+EchI1076r/v7VWgtMX1xRXA1nf1kV60fu3wO
 3TwSGAjqf9wdUqEaOxDzJOpIkbRdorEiPcdvIOactZNtTDLg3ofi/1FUcEjRkgkaWCi0TWTWd6n
 iGi3e3IhficH2b6soPO6Q8b2zlv4d5YTxLJwbJk3k7LBAxPv2RbQXdJIEc2UqTfDeULYHvMhCC3
 psvpJwx4NpMWLQKxP2YmGE+PHftTr1k284/XVT4Znc4ZfQW45oXQBZnf8s43wovCY7gcTmTRPne
 k+CHmW5YbGmHc/w==
X-Developer-Key: i=abel.vesa@oss.qualcomm.com; a=openpgp;
 fpr=6AFF162D57F4223A8770EF5AF7BF214136F41FAE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA1NCBTYWx0ZWRfX/J4aMnY1pr4W
 2SNEyevM6s9aWiPmTtFCJd0j0O88/89/9up/sJrXYDlg9WA4Iek890IlVIhLb88kklXD2/jyYZD
 1W+n4yqNv75Vsb6jQakWgCHp2xIvG/N5HVfMMZvnv3LTMz96NFy4SvJtuIk/PhK7WS1P6QiprJC
 j0zlOslF9JdxSz4Hyi5BAeQMWNMqq6TqO4cuO4AgvqIabUs1Lzo1iA0LwBkVujitq5VRBZALa0a
 tquSLoW9WaJDO+NlSIDqaLzcDRiEqNsr+PxSZh6Pc9VokLQGvRRVoAQJ7jPnR1+1grLwUqo8Wak
 L3w1SSS5O52qo6TaLqR404O9lknQb7eph1LFAEScJOd8mfQfwm+tXET2ZzW0S3C++AzN8mLcOrH
 LyGXFHSjklAiXE3nLMlmv7PPHs3VeNoFETXgSr7ijx58hwG+e6+qoG3Cr6FNJLUm16Hk9e6aAHO
 2H0Q42TJC2maEDlXANQ==
X-Proofpoint-ORIG-GUID: s9ziyc6tAH6RQ8jghz5iYunZdToLj-qN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA1NCBTYWx0ZWRfX/ARzo53mmzQj
 vtVr1lQjOvDNgXZA50gIgETtrEwSLX0suT80JsO78uJVyZvvh4GFlzrhiziLbfY6NNLzieoBlKZ
 YGVUz713CIyX5C0XX4nz9+p6LTDwndk=
X-Authority-Analysis: v=2.4 cv=eoBKXYpX c=1 sm=1 tr=0 ts=6b16dc1d cx=c_pps
 a=0mLRTIufkjop4KoA/9S1MA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=5Ucdq84sWb-xOUiTCboA:9 a=QEXdDO2ut3YA:10
 a=WgItmB6HBUc_1uVUp3mg:22
X-Proofpoint-GUID: s9ziyc6tAH6RQ8jghz5iYunZdToLj-qN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 adultscore=0 bulkscore=0
 spamscore=0 impostorscore=0 malwarescore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070054

A hibernation image is restored after a power cycle, by a kernel that
may have started or attached to the remote processors itself. Neither
the processors nor the shared memory, smp2p and GLINK state they use
match what the image remembers, so the restored kernel cannot talk to
them, and cannot stop them either:

  qcom_q6v5_pas d00000.remoteproc: fatal error received: xport_smem.c:709:Assertion 0 failed

Make sure a hibernation image holds no session with a remote processor.
Before the image is created, and before the kernel that loads an image
jumps into it, unbind the remote processors. The ones we attached to
are detached from by the remove callback rather than stopped, once the
devices depending on them are unbound, so that they keep running. Once
the restored kernel runs again, or if the hibernation or restore fails,
bind them again.

If a remote processor cannot be detached from, or the devices to bind
again cannot be remembered, give up on the hibernation. A remote
processor that probes while the others are unbound is not bound, it is
probed again once the hibernation is over.

Unbinding rather than just stopping them matters for the devices that
depend on what a remote processor provides. fw_devlink makes the
remote processor the supplier of the consumers of nodes below it, like
the LPASS macros using the clocks of the ADSP, as those nodes only get
devices once the remote processor runs. Stopping the ADSP alone takes
those clocks away from under the macros and resets the machine, while
unbinding it unbinds the macros first and probes them again once it is
bound again.

The kernel that loads the image must not have attached to a remote
processor that it cannot restart, as that processor will not accept a
new GLINK session afterwards. For the same reason, a hibernation that
is given up on after the remote processors were unbound leaves such a
processor unusable until the next boot.

Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
 drivers/remoteproc/qcom_q6v5_pas.c | 270 ++++++++++++++++++++++++++++++++++++-
 1 file changed, 268 insertions(+), 2 deletions(-)

diff --git a/drivers/remoteproc/qcom_q6v5_pas.c b/drivers/remoteproc/qcom_q6v5_pas.c
index b29ba49bc93e..f9c1587f7cef 100644
--- a/drivers/remoteproc/qcom_q6v5_pas.c
+++ b/drivers/remoteproc/qcom_q6v5_pas.c
@@ -22,6 +22,7 @@
 #include <linux/platform_device.h>
 #include <linux/pm_domain.h>
 #include <linux/pm_runtime.h>
+#include <linux/suspend.h>
 #include <linux/firmware/qcom/qcom_pas.h>
 #include <linux/firmware/qcom/qcom_scm.h>
 #include <linux/regulator/consumer.h>
@@ -146,6 +147,8 @@ struct qcom_pas {
 	struct qcom_pas_context *dtb_pas_ctx;
 
 	struct qmi_tmd_client *tmd_inst;
+
+	struct list_head node;
 };
 
 static void qcom_pas_segment_dump(struct rproc *rproc,
@@ -922,6 +925,215 @@ static int qcom_pas_setup_tmd(struct qcom_pas *pas, const struct qcom_pas_data *
 	return 0;
 }
 
+static LIST_HEAD(qcom_pas_list);
+/* Protects the lists below, except the rebind one, and the hibernation state */
+static DEFINE_MUTEX(qcom_pas_list_lock);
+
+struct qcom_pas_unbound {
+	struct list_head node;
+	struct device *dev;
+};
+
+/* Remote processors to bind again once the hibernation is over */
+static LIST_HEAD(qcom_pas_unbound_list);
+
+/* Platform devices that had a driver before the remote processors were unbound */
+static LIST_HEAD(qcom_pas_rebind_list);
+
+/* Set while the remote processors are unbound for a hibernation */
+static bool qcom_pas_hibernating;
+
+/* What went wrong while unbinding the remote processors, if anything */
+static int qcom_pas_hibernation_err;
+
+static int qcom_pas_unbound_add(struct list_head *list, struct device *dev)
+{
+	struct qcom_pas_unbound *unbound;
+
+	unbound = kzalloc_obj(*unbound);
+	if (!unbound)
+		return -ENOMEM;
+
+	unbound->dev = get_device(dev);
+	list_add_tail(&unbound->node, list);
+
+	return 0;
+}
+
+static int qcom_pas_note_bound(struct device *dev, void *data)
+{
+	if (!dev->driver)
+		return 0;
+
+	return qcom_pas_unbound_add(&qcom_pas_rebind_list, dev);
+}
+
+/*
+ * Make the remote processor known to the hibernation notifier. If the remote
+ * processors have been unbound for a hibernation already, it is too late for
+ * this one to be unbound with them, so have it probed again once the
+ * hibernation is over instead.
+ */
+static int qcom_pas_list_add(struct qcom_pas *pas)
+{
+	struct qcom_pas_unbound *unbound;
+	int ret;
+
+	guard(mutex)(&qcom_pas_list_lock);
+
+	if (!qcom_pas_hibernating) {
+		list_add_tail(&pas->node, &qcom_pas_list);
+		return 0;
+	}
+
+	list_for_each_entry(unbound, &qcom_pas_unbound_list, node) {
+		if (unbound->dev == pas->dev)
+			return -EPROBE_DEFER;
+	}
+
+	ret = qcom_pas_unbound_add(&qcom_pas_unbound_list, pas->dev);
+
+	return ret ?: -EPROBE_DEFER;
+}
+
+/*
+ * A hibernation image is restored after a power cycle, by a kernel that may
+ * have started or attached to the remote processors itself. Neither the
+ * processors nor the shared memory, smp2p and GLINK state they use match what
+ * the image remembers, so make sure the image holds no session with a remote
+ * processor.
+ *
+ * Before the image is created, and before the kernel that loads it jumps into
+ * it, unbind the remote processors. That stops the ones we started, after
+ * unbinding the devices that depend on what they provide, like the audio
+ * macros using the clocks of the ADSP. The ones we attached to are detached
+ * from instead, by the remove callback, so that they are not stopped. Once the
+ * restored kernel runs again, bind them again, which also probes their
+ * consumers again.
+ */
+static int qcom_pas_hibernation_unbind(void)
+{
+	struct qcom_pas_unbound *unbound, *tmp;
+	struct qcom_pas *pas;
+	LIST_HEAD(unbinding);
+	int ret;
+
+	/* Remember which platform devices have a driver now */
+	ret = bus_for_each_dev(&platform_bus_type, NULL, NULL, qcom_pas_note_bound);
+	if (ret)
+		return ret;
+
+	scoped_guard(mutex, &qcom_pas_list_lock) {
+		/* A remote processor probed from here on is not to be bound */
+		qcom_pas_hibernating = true;
+		qcom_pas_hibernation_err = 0;
+
+		list_for_each_entry(pas, &qcom_pas_list, node) {
+			ret = qcom_pas_unbound_add(&unbinding, pas->dev);
+			if (ret)
+				break;
+		}
+	}
+
+	/*
+	 * Not under the lock, which the remove callback takes. A device still
+	 * being probed holds its device lock, so this waits for it.
+	 */
+	if (!ret) {
+		list_for_each_entry(unbound, &unbinding, node)
+			device_release_driver(unbound->dev);
+	}
+
+	scoped_guard(mutex, &qcom_pas_list_lock) {
+		list_splice_tail_init(&unbinding, &qcom_pas_unbound_list);
+		if (!ret)
+			ret = qcom_pas_hibernation_err;
+	}
+
+	if (ret)
+		return ret;
+
+	/* Keep only those which lost their driver along the way */
+	list_for_each_entry_safe(unbound, tmp, &qcom_pas_rebind_list, node) {
+		if (!unbound->dev->driver)
+			continue;
+		list_del(&unbound->node);
+		put_device(unbound->dev);
+		kfree(unbound);
+	}
+
+	return 0;
+}
+
+static void qcom_pas_hibernation_bind(void)
+{
+	struct qcom_pas_unbound *unbound, *tmp;
+	LIST_HEAD(binding);
+	int ret;
+
+	scoped_guard(mutex, &qcom_pas_list_lock) {
+		qcom_pas_hibernating = false;
+		list_splice_init(&qcom_pas_unbound_list, &binding);
+	}
+
+	list_for_each_entry_safe(unbound, tmp, &binding, node) {
+		ret = device_attach(unbound->dev);
+		if (ret < 0 && ret != -EPROBE_DEFER)
+			dev_err(unbound->dev, "failed to bind after hibernation: %d\n",
+				ret);
+
+		list_del(&unbound->node);
+		put_device(unbound->dev);
+		kfree(unbound);
+	}
+
+	/*
+	 * Binding the remote processors again binds the devices depending on
+	 * them again as well, but not necessarily those which depend on those
+	 * in turn: a device unbound before its supplier through a link of its
+	 * own, like a SoundWire controller using the clocks of a LPASS macro,
+	 * is not probed again when the supplier comes back. Give every device
+	 * that lost its driver another chance.
+	 */
+	list_for_each_entry_safe(unbound, tmp, &qcom_pas_rebind_list, node) {
+		if (!unbound->dev->driver) {
+			ret = device_attach(unbound->dev);
+			if (ret < 0 && ret != -EPROBE_DEFER)
+				dev_warn(unbound->dev, "failed to bind after hibernation: %d\n",
+					 ret);
+		}
+		list_del(&unbound->node);
+		put_device(unbound->dev);
+		kfree(unbound);
+	}
+}
+
+static int qcom_pas_pm_notify(struct notifier_block *nb, unsigned long action,
+			      void *data)
+{
+	int ret = 0;
+
+	switch (action) {
+	case PM_HIBERNATION_PREPARE:
+	case PM_RESTORE_PREPARE:
+		ret = qcom_pas_hibernation_unbind();
+		/* A notifier that fails is not told that the hibernation is over */
+		if (ret)
+			qcom_pas_hibernation_bind();
+		break;
+	case PM_POST_HIBERNATION:
+	case PM_POST_RESTORE:
+		qcom_pas_hibernation_bind();
+		break;
+	}
+
+	return notifier_from_errno(ret);
+}
+
+static struct notifier_block qcom_pas_pm_nb = {
+	.notifier_call = qcom_pas_pm_notify,
+};
+
 static int qcom_pas_probe(struct platform_device *pdev)
 {
 	const struct qcom_pas_data *desc;
@@ -1049,16 +1261,23 @@ static int qcom_pas_probe(struct platform_device *pdev)
 	if (ret)
 		goto remove_ssr_sysmon;
 
-	ret = rproc_add(rproc);
+	ret = qcom_pas_list_add(pas);
 	if (ret)
 		goto remove_setup_tmd;
 
+	ret = rproc_add(rproc);
+	if (ret)
+		goto remove_from_list;
+
 	node = of_get_compatible_child(pdev->dev.of_node, "qcom,bam-dmux");
 	pas->bam_dmux = of_platform_device_create(node, NULL, &pdev->dev);
 	of_node_put(node);
 
 	return 0;
 
+remove_from_list:
+	scoped_guard(mutex, &qcom_pas_list_lock)
+		list_del(&pas->node);
 remove_setup_tmd:
 	if (pas->tmd_inst)
 		qmi_tmd_exit(pas->tmd_inst);
@@ -1084,10 +1303,36 @@ static int qcom_pas_probe(struct platform_device *pdev)
 static void qcom_pas_remove(struct platform_device *pdev)
 {
 	struct qcom_pas *pas = platform_get_drvdata(pdev);
+	bool hibernating;
+	int ret;
+
+	scoped_guard(mutex, &qcom_pas_list_lock) {
+		list_del(&pas->node);
+		hibernating = qcom_pas_hibernating;
+	}
 
 	if (pas->bam_dmux)
 		of_platform_device_destroy(&pas->bam_dmux->dev, NULL);
 
+	/*
+	 * A remote processor we attached to has to keep running across a
+	 * hibernation, there may be no firmware to start it again with. Let go
+	 * of it now that the devices depending on it are unbound, so that
+	 * rproc_del() does not stop it. If that fails, it is stopped below and
+	 * the hibernation is given up on.
+	 */
+	if (hibernating && pas->rproc->state == RPROC_ATTACHED) {
+		ret = rproc_detach(pas->rproc);
+		/* Someone else may still hold the remote processor */
+		if (!ret && pas->rproc->state == RPROC_ATTACHED)
+			ret = -EBUSY;
+		if (ret) {
+			dev_err(pas->dev, "failed to detach for hibernation: %d\n", ret);
+			scoped_guard(mutex, &qcom_pas_list_lock)
+				qcom_pas_hibernation_err = ret;
+		}
+	}
+
 	rproc_del(pas->rproc);
 
 	if (pas->tmd_inst)
@@ -2123,6 +2368,27 @@ static struct platform_driver qcom_pas_driver = {
 	},
 };
 
-module_platform_driver(qcom_pas_driver);
+static int __init qcom_pas_init(void)
+{
+	int ret;
+
+	ret = register_pm_notifier(&qcom_pas_pm_nb);
+	if (ret)
+		return ret;
+
+	ret = platform_driver_register(&qcom_pas_driver);
+	if (ret)
+		unregister_pm_notifier(&qcom_pas_pm_nb);
+
+	return ret;
+}
+module_init(qcom_pas_init);
+
+static void __exit qcom_pas_exit(void)
+{
+	platform_driver_unregister(&qcom_pas_driver);
+	unregister_pm_notifier(&qcom_pas_pm_nb);
+}
+module_exit(qcom_pas_exit);
 MODULE_DESCRIPTION("Qualcomm Peripheral Authentication Service remoteproc driver");
 MODULE_LICENSE("GPL v2");

-- 
2.54.0

