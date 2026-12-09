Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828946;
	b=hrcX8EKW/tULBUIpb39bn2rhyDzYQEhJzvjQykyMS6h9QOkBgjGqMIBv1dX/0pf2UTdm
	 Czu5G/jURk+V7Ibh83ngB+eQVAc/7Vn4wtey4XqMSdDCHBvSzSKFGDLdyFDiGnfrx+VY1
	 SkoqgmmcJIMPXzmDwmonBkpFVhJKIFf0NxsOt5+2bteeU6AM9JMcWatx6t2hoBh5m161J
	 1GXE5KmA+Q+tW6MkG4EQVjuDUiXgt9mAAS1GeD/APjrB2rOOaGnfe5Xm7LGk4/u74W0o+
	 KPhFWwnvnpqUatcIGuiBFVX2sUNcmtLp8hxdZeOjUCPTduyxORETtxoj23HAvfCiShw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828946;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xGvay4fotr20atZcNss5HWvI+cxZV83+7mUNiQaEmpA=;
	b=BrVqEOWTqvR3AJOTaD1fOaG+C5CScYmAFk2MpKsge5kYLNDayIcc7l2hNSVWw+OeRbmf
	 rbEfRAMt01n2md1UYP8VCYMu5eiZ+frGMywdKlpFj6im20Pt5/vpyG1EdfXcrzDCsHh3U
	 Obr3e05XHJZOA/mmTvOYxOQBzUFxcBigtUZW+K82XPAO+47lmDt8SRvmA8Mfi+9RVUcwV
	 6UHI27QtxWH9SL1DQoMskBppY+wksvr/XT3iteqhSK+x7nTUm92b6PiEdO6yoBBkHv06F
	 rVh/gJ/3IRuclxZxhc8d1QmQIdjCzPjv7KDU/BG7lbs1W+Yv5lMZGa3feEuIkYqvRzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d+G93CIv;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Po5HiBk0;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EB98606A33C
	for <linux-arm-msm@vger.kernel.org>; Wed,  9 Dec 2026 15:09:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EB98606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d+G93CIv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Po5HiBk0
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9BEiOg1063050
	for <linux-arm-msm@vger.kernel.org>; Wed, 9 Dec 2026 15:09:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xGvay4fotr20atZcNss5HWvI+cxZV83+7mUNiQaEmpA=; b=d+G93CIvHSg2nKcF
	F4lKeNn4UzdGR3083d1zOHiU3deXis1AxfEvQMSMJVG7KXbFTKaFL+xfg/0qRdyB
	uhwPc73PqlWAHwC5OWcbmYH5gquTDlnCJmYTIBeASk18ItyKHw/Hj1bMF6wHA0ag
	jueWI0mG3FV8lnqzEgthvZRnCBhxChqb1aZdXIQbfme6WgK8onSLN13vbNkP2TpZ
	QI5t1nFO0iwLzS8LTPFvgyy7zk7dtQ6q15GAuNkYzmY7D8J0Bg9GaxoWYVlui2jZ
	p4MvB1A8KSyvMnpM7KHiFjWVen9ARAGEcVKgtMSdYIgr3HwCl4opzDGKr83Bd5tf
	42mtkQ==
Received: from mail-yw1-f198.google.com (mail-yw1-f198.google.com [209.85.128.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf5xqs1yd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 15:09:04 +0000 (GMT)
Received: by mail-yw1-f198.google.com with SMTP id 00721157ae682-8b35b88aa94so15956217b3.3
        for <linux-arm-msm@vger.kernel.org>; Wed, 09 Dec 2026 07:09:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796828944; x=1797433744; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xGvay4fotr20atZcNss5HWvI+cxZV83+7mUNiQaEmpA=;
        b=Po5HiBk0IBRNidRnHc3twOSAYZHWsxQGw5tHh5VGEvWTki3SJCzhet1MXjzUfkMhmm
         VyCSAZzQNAsDEi/c6fJA0a8A8XdHfJsxlqGa838cmMXmE9JARYxezRWlRX1o5hGAc8CR
         YEv1pfVxQJT0pC/kmBt9REofCp/NO6VFG6l9y+/Rfs3IV03Yy6OHsJOjHjeGx0xDOEfz
         kHLVbkugiJyrnYH/W76VK8vgH+NtDeQYL3gvMDGS4lX+Lb47HmyRSnqSmdQn1qnlNkLu
         1iVBWJDhopW6Nf569qKLkszeilXxhqLgr4A9r6418ZOGFWLf/hY2C8xf8fJlDBOQ+ou0
         7Pdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796828944; x=1797433744;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xGvay4fotr20atZcNss5HWvI+cxZV83+7mUNiQaEmpA=;
        b=1ZAV8B1cRG5wuxaYf69AUrfNMtdlWTfAixulzTYAL4lHkBoj7uDns4js55AAonWuJu
         kaOxjUy4Tf0mhFpcIivDdwcJHdeCFSJJp3Cj7gJoR1I4hijknuTMlxhiPFEHL4DClHLK
         wj3lVmYgpJzOXwsJWO/1bRwaAhK0BejE2xeS83H1K/jKoEv0PsKLkNNxTQRi7hIAQjKo
         V9Eurle+2cWO5yhhpDS2j9vEjDhTX7xt6GuWoXCBjCplNRjjvVZ8JBR/XbRTimUh2EqD
         n9a7Ka/rrJCq3mkq1Z4bCmPkXua46OaQwrwruLk71hpGP7ztN6jvgf5mW4xTbeN5LlJ4
         xOUA==
X-Forwarded-Encrypted: i=1; AL+hErE3b1nK3LOjCaeHEp9ZQ3RP67OkNfHmrZT5SlnIId6Xe3cq02M2nbxuIOkIERqxxdKiGdedNPJtgdjuhlKb@vger.kernel.org
X-Gm-Message-State: APuU4Z9IDaRSUO9BY+y6+VB+2pe/LAw5EkcNafZzd7NUFbMEbLAe4dHe
	bWspOotwPQMl+tPYNWXVFyn1SDp0aDOBBJnXjM4ISLkJHKUmXOaFnK8mlmNBxm9YuBcjF0X3E8u
	Afu406DPzVsYmMImPs0ljRiUs0lcaQYiNOw5XPe9Y3Dygek+EGOstfKaJtX2nPU6u1mQc
X-Gm-Gg: AZFdTZdBCp16x0FViKKRDgxoGfegaHYl7W7VXXb+VmPib87lD4/+5FQIwa6rtW1b785
	SXGg4l4HWooo7GkX0EctY1Dd7vUZHIQE6iH44Lh+eHV7BblGEg5egB0iQ4QpoA/h+Tv6LI6Wfpy
	VDqjSALNg/0An4PdovksBFY3TIqNcKZ+RJoLm2HDXRE1CrgqQu04iKWbvzAQak/giyiEGjwVzWx
	G4ukMp7f0RcxSii18t6PqHJ+LXHw8uyPPkNIbW7+/2QsrZKtuwjjXrOZDmAnPgU8rTyvDmc/ytI
	qHZMn8yVaHxWicRmTKZhtZr+ecsPNEg/ta1r7WfU04C3jOqMyLHIrZOTrL5WV1sFzyxwhhDFwCz
	DA1WCjdMVW5XGamSVYpL4Tlg+TcG06c/sV2MyFflQB1BL/y9EEyUcyEcRWptyI6AgpyBFL5BrLv
	DI7GmbWmrXYBDKvnEvYXDPqlbB/ANlDzG9z+zoIlUy2z60qmPxFDqp5txsG9f1lhI=
X-Received: by 2002:a05:690c:602:b0:8ae:8021:568b with SMTP id 00721157ae682-8b735adeefbmr11622597b3.55.1796828944107;
        Wed, 09 Dec 2026 07:09:04 -0800 (PST)
X-Received: by 2002:a05:690c:602:b0:8ae:8021:568b with SMTP id 00721157ae682-8b735adeefbmr11622207b3.55.1796828943462;
        Wed, 09 Dec 2026 07:09:03 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc0ed116e1sm42717845e9.1.2026.12.09.07.09.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:09:02 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 16:08:37 +0100
Subject: [PATCH v25 05/11] crypto: qce - Include algapi.h in the core.h
 header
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
Message-Id: <20261209-qcom-qce-cmd-descr-v25-5-06fa78ed43f7@oss.qualcomm.com>
References: <20261209-qcom-qce-cmd-descr-v25-0-06fa78ed43f7@oss.qualcomm.com>
In-Reply-To: <20261209-qcom-qce-cmd-descr-v25-0-06fa78ed43f7@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        Herbert Xu <herbert@gondor.apana.org.au>,
        "David S. Miller" <davem@davemloft.net>,
        Udit Tiwari <quic_utiwari@quicinc.com>,
        Md Sadre Alam <mdalam@qti.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Stephan Gerhold <stephan.gerhold@linaro.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>,
        Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Peter Ujfalusi <peter.ujfalusi@gmail.com>,
        Michal Simek <michal.simek@amd.com>, Frank Li <Frank.Li@kernel.org>,
        Andy Gross <agross@codeaurora.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Vignesh Raghavendra <vigneshr@ti.com>
Cc: dmaengine@vger.kernel.org, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-crypto@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        brgl@kernel.org, Bartosz Golaszewski <bartosz.golaszewski@linaro.org>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1296;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=jBUyjsGBsFGNSfBSROOJ6JRgfSyXbOjxhaZbU03VvTg=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrGW783vU+RraOaxkhWxylRsEogDZERPIRP+AW2
 7XDooFCNe2JAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCaxlu/AAKCRAFnS7L/zaE
 w3GZD/9qhDgVfY55s/8wiCeMeMh+hLyRoX5W9pAIrG9lcoARQNtxqRq28NUTVE+2S/omhp/mkYM
 MAbIlD3y5n22hi/mYbrzL/jAxVlOjZjDSyrFE9vhNfuKRDBtq0ZcHrroUY3bf83hqJI29sSSeTv
 lazcSX9ykhkcFSXmOcZiAozBxFTC17G2ypcDbt9HbbWTBz04U3eYtlBIffN/U2WgXDbBHZdabw+
 5FCyX3OSGw5TiLh/DGQdtJEXuAfMYGkwrol2rcU3xORsTILfkLV2DRdqFA5fNU/PSId33eOMF/v
 WeIhGbA/Y2VPJbC4K4Pe2uolGij67/tfauCWW1cRtK3O1QP5PWzS23/tkgW+4NbyLrRT3PwHiIK
 KVhtNH5MzmUM1oO14Ra5hySKwz6Y+2Q3y32dTkXg57c5b74U8rSR0icEMpE+Cn8Cq9+fNXvy8HC
 Fbq1hjWCPV0KIVOiJOKlSX1GZULRndHxKiRj27BTAvXOlSGYjtKXWdT2jp5UQLIIwAWvL5OAmTW
 dquABXh9ylSU8orn4MQQLhgItUvR7XQDiB/lTdVqAMMXrkRN1UoZD61510O+jHL6ZIbMaelnUs3
 qNgTuypF8uRhZxYZ1+jsKIatgMrJOKa1cXdd+9jqLmMqu1MmLHhsIlAkFQo7hgLditD9Hy7cDeU
 E5IDf68383zQIHA==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Authority-Analysis: v=2.4 cv=OJWyTiaB c=1 sm=1 tr=0 ts=6b196f10 cx=c_pps
 a=g1v0Z557R90hA0UpD/5Yag==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=KKAkSRfTAAAA:8
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=VbU8e8XfQsasJhVEFiIA:9 a=QEXdDO2ut3YA:10
 a=MFSWADHSvvjO3QEy5MdX:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfXyTQl9UxX9oSH
 9WunV+x0QKHC+cZpmHXcXI1gbrPZcfmU0OJzsUApyWhaGMtEkcTi95TY27I+vbuJKl7b8rygWVN
 iNYSVTFMEwDMDqr6G92mucX4Qjzr0r8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA1NyBTYWx0ZWRfX5yJEcKNyEVeB
 jcDGF6RaTXocc/xPdp/8A6Pmn6gKkfpDp1Z6BP5wV0c3mEkM61b3MCt3v/MRUvLBexyove0For7
 uG9d4HJ9rCK6egqEj4XrIIIsqbyIwwUKGTfJteeHcci1dLziZkLp1VMoCJcUds8l27YR7K5JxF/
 dkv1n+bKkXCORPwOw0r8sjGpPAyXHJrYml3ul+99THfty/B2dKgGpB/ZrAtbSJg2hTDqSOYBXR1
 YvrqatyYGlI5pBL2sLj+ubeiSBoGDzQSqJHkzZw7qj0Iql5r1s1JGq0j2qdHY74280JH0BPmriA
 9RZ8GAB7sZRy3wFb4cc0uM43hUlZwAE8y7ZVfA3NUdM0jGBOCL6V6KhFghBa2vgMj4fjcUqdAys
 bnQMOBD8U1flniEOQGUp0gKHemXwP00RaMcZL0Zh4mEn9vfaTW870qVUtLM5CewmYdQSAdc45RQ
 tUWiSATnoLG4QO5L1lg==
X-Proofpoint-ORIG-GUID: 92el6w28z0axpKiJ-km1QzxqWqs0WiV-
X-Proofpoint-GUID: 92el6w28z0axpKiJ-km1QzxqWqs0WiV-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 bulkscore=0 adultscore=0 spamscore=0
 priorityscore=1501 malwarescore=0 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090057

The header defines a struct embedding struct crypto_queue whose size
needs to be known and which is defined in crypto/algapi.h. Move the
inclusion from core.c to core.h.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@linaro.org>
Reviewed-by: Manivannan Sadhasivam <mani@kernel.org>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 drivers/crypto/qce/core.c | 1 -
 drivers/crypto/qce/core.h | 1 +
 2 files changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/crypto/qce/core.c b/drivers/crypto/qce/core.c
index be697ff466b7d366c9f6ae83220463a2bc43994e..2f6ebcc722772ffbcb4e384097800dd63668c51c 100644
--- a/drivers/crypto/qce/core.c
+++ b/drivers/crypto/qce/core.c
@@ -16,7 +16,6 @@
 #include <linux/pm.h>
 #include <linux/pm_runtime.h>
 #include <linux/types.h>
-#include <crypto/algapi.h>
 #include <crypto/internal/hash.h>
 
 #include "core.h"
diff --git a/drivers/crypto/qce/core.h b/drivers/crypto/qce/core.h
index 6eda6e617b811420c0c3cc53988cb15a23abafe2..53a6aa0fa71b337f28301c0093c1847e30ddd803 100644
--- a/drivers/crypto/qce/core.h
+++ b/drivers/crypto/qce/core.h
@@ -8,6 +8,7 @@
 
 #include <linux/mutex.h>
 #include <linux/workqueue.h>
+#include <crypto/algapi.h>
 
 #include "dma.h"
 

-- 
2.47.3

