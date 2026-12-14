Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260307;
	b=GNLd5hJFbLEsmNdkJuxPolLWF9b7GH2Ucr8uEulSKQlPMWqc3lkiaMsdvTRe4ZOJ3CD9
	 iE0jHseAwIvI/cT8Ff8sm0itOj9tfENw4m4gmydw+HfJ6UhPDVLsYiF3eNzqVhoFWg2YA
	 /+2SDaatBZobGloa4CJ+1ICKtixscGaXf3P7SFu+DxyTHGCm0dJxXuj1xfdggSL230yXI
	 66oXs/rwSig3I8dEwXU1JPfnG48sWqo/+ZSC302OXkHkoWpG0xUjHDlfpngECT5RaPqqR
	 P3s4Oceo6QmxfrSJN8j1C4/uVQFMfmFMCsLDjoIyNLnRW5fiqYrWA36oF9n3t8CaDcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260307;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=j0QBjwSu3lqPBZzkI7gDKnWoPd/vRKNWc3CDbwTaIKU=;
	b=ilV8yB/4WbUDypPZRCNgXS2bC9VsLyqjjxnYXjz5tErUxkGUNpxA8C5GSawlwLMaMV//
	 ruG/LhnS2ZU9bwYlFideG8GNm//qqMJcPXdSerq+rBQIV/Np0o5lMTC4RH8OcwiUMCkKf
	 H+2PYJpiFw+ulHzi4Ou5BW0gxZ7P9xQHgdtDFiJL6pz0YHkj+zdAxutSi9o1keoVQlt/u
	 tTpX0NG3vGUhBkLH//SkLA+zdHV8t8jWEUIJMvsrYSkKBPoUeRpBxXmbI+TwgME34JDVw
	 CyRmM8vYqq97sDexm7Ggynn1gObJJwV9YUQl5oOaDmx0GRJozpaZJVIfUHBUA50nHPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XYYvlPlF;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b2UqldnY;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44674606A331
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 14:58:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44674606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XYYvlPlF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b2UqldnY
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEDjwxc1132247
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 14:58:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	j0QBjwSu3lqPBZzkI7gDKnWoPd/vRKNWc3CDbwTaIKU=; b=XYYvlPlFmwMXW3yL
	8CtCfQ0E45OTe6duaKEAqHaT7Ymak4GyLQjlzIPK5OyrXJHM9utzl0hpyVMGlMcI
	IRqDn432qt7HRZG1N4IF+xZUxdTwjf8OsCMEkZjnxoqZlCXGIXFTQT+yQp9oUU/6
	r01vMYsG/8nstphAoTl6L5XI+9ywxfGpmGZnIzwLjFeYV9/DojnJ/KJxW6tXEltO
	6d9iShfUExIBVCLrFUIxlqIDUdzAAZO+uomInZqorK/Nfq2k/4IBE4LhjxV7iiC3
	TW/prZ3OalH109Fde4DtCFzqn+1K+5l/8axAhu3rQqfdEqCYONLWyCuJ48JLdjsQ
	Z2hang==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcxphcw9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 14:58:26 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e09abcc92aso1921468b3a.2
        for <linux-arm-msm@vger.kernel.org>; Mon, 14 Dec 2026 06:58:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797260305; x=1797865105; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j0QBjwSu3lqPBZzkI7gDKnWoPd/vRKNWc3CDbwTaIKU=;
        b=b2UqldnYP8/AnvAxRal88oE8Maoj06XtStoJpeYV1MnmubjKan2ML4yRtRyn9sgQyp
         zhF4gj1RniGCcGfzWRDAbr8dbAo/E0zT27QjtXS295ScXl71YyqqX0FxxuouNdYgwaXm
         5bS3iq/ttSvruyR5wZ9SLzjoD9HjOv+tsGaXxOVsXSohfEtzVaszUFJt/7cp4bnzbQ8T
         8Xorr0IsriFJuJNxgNMPmMDdr4jFUcgUvxdp/iSFNckxSRfBhjtkbI04b1+XpQ58JIVK
         nNfC+BROatLmo3WqsGe1Pe17ly38AFWIafOZNrzMDJJupgYRounl0yCadyglWjBUytr0
         zt2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260305; x=1797865105;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=j0QBjwSu3lqPBZzkI7gDKnWoPd/vRKNWc3CDbwTaIKU=;
        b=Hgb+cZjFaVkk4gXsHY0L/v4CZm2yeOO/Uv3ddFL1K4o5l1dl0MikKmInsTiSl7z71G
         Vw+WMnt15HApQXal+DDs4uGlJqghdLyeqX9PPsFQcINY8WInumoJCpYE2iFGFeQxOHdk
         n2ZMDKFHDF+iUPeg0XdFOXcPV+xrGyf8HkEAe6/xupLTKieoPPfaiiObwFKOijFOfYIL
         erQ75Q+/9+M3ZxC7xn9bDNLzfUAjYC9nMwdAxQG6vr0AtSYxrugqvOjHPX5S/+3KwhJ+
         fAEiZXvW6KqGg7kv7zIrJ56UT9Cxl4KctUWhXOgU7hLHayqGI08JfsY95aM+xxISDlaD
         Svxg==
X-Forwarded-Encrypted: i=1; AL+hErHOo8nULxJGNtIV9RanGdidydO+SP64YmUrc5tq3zZcagxSTF0HOQCO0gL0Zv2QVgUbuP9x3h+KzXSYX7w4@vger.kernel.org
X-Gm-Message-State: AB4q+uEjsZavoThpqXsMc7PchLUWmGLmHJLK8aVi1E9jrGDnpghbyVZx
	zk0EhqgH48IxoSM7Hho1FB56hY1ygBJMsZmqS08FHPd7Wdvk8K749/g7Y84dfddgjjB6PjQEN5w
	Npp9YM6FMZhYEDH0eKnLhJwDVc9HpPDjsyFdBx3bR/1HryhTx6WDzVv1AnYH/RvjR0q2z
X-Gm-Gg: AZFdTZfc9gBmYtxXuy8fdKxzRrqjtiDrIJ1YeOizBkPIQ6uHY+R0zDXEqLDENzqa0u2
	yI0prDKhAFrljve8yKH4b+ALE28jCev3NuHOrtLm+f+soFJT35btXJDK9Sv0UkTEgFXngKkbEek
	t7fw6/oKM62Z4LlAUM8KlK/R2EGbRQPbzZ5JeBVDzGXMQrNuaSACRUYkdIum68ik4CvBK5YVH5M
	j9eL9PVq43R4wTy633hUcJDrRAArl7XdzJVaGbGFRstmSbMHQFDEEewEJ9q7Y1ex80v+biMcZPT
	Ru5qb335kTosrbz4TEQ8m/xplLniW9K+IfO1vwJ+cKEA8qMaBcWK3ZdI6EEPYyIPWGUq88ezvIg
	b8m7iVAPAkOXKf565tvfVXg/6oTKQ6p8b43Q6PD4vbS+njuvpoxg3knJffLI9Z6dwulS6C9KqSw
	9GR85NPDOhgs8cohkvX9CkDorepSqL3dPK
X-Received: by 2002:a17:90a:c88b:b0:3ac:fe93:a731 with SMTP id 98e67ed59e1d1-3b8e0746527mr5125091a91.56.1797260304930;
        Mon, 14 Dec 2026 06:58:24 -0800 (PST)
X-Received: by 2002:a17:90a:c88b:b0:3ac:fe93:a731 with SMTP id 98e67ed59e1d1-3b8e0746527mr5125069a91.56.1797260304383;
        Mon, 14 Dec 2026 06:58:24 -0800 (PST)
Received: from yli42-gv.qualcomm.com (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b92b6221dasm265609a91.14.2026.12.14.06.58.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 06:58:24 -0800 (PST)
From: Yin Li <yin.li@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 22:55:32 +0800
Subject: [PATCH v6 4/6] arm_mpam: Add support for memory controller MSC on
 DT platforms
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
Message-Id: <20261214-mpam-resctrl-dt-knp-support-v6-4-d66399ede171@oss.qualcomm.com>
References: <20261214-mpam-resctrl-dt-knp-support-v6-0-d66399ede171@oss.qualcomm.com>
In-Reply-To: <20261214-mpam-resctrl-dt-knp-support-v6-0-d66399ede171@oss.qualcomm.com>
To: James Morse <james.morse@arm.com>, Rob Herring <robh@kernel.org>,
        Shanker Donthineni <sdonthineni@nvidia.com>,
        Ben Horgan <ben.horgan@arm.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Catalin Marinas <catalin.marinas@arm.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Danilo Krummrich <dakr@kernel.org>,
        Reinette Chatre <reinette.chatre@intel.com>,
        Fenghua Yu <fenghuay@nvidia.com>, Jonathan Cameron <jic23@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Gavin Shan <gshan@redhat.com>,
        Johan Hovold <johan@kernel.org>, Conor Dooley <conor@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Yin Li <yin.li@oss.qualcomm.com>, Andre Przywara <andre.przywara@arm.com>,
        Drew Fustini <fustini@kernel.org>,
        =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
        Shaopeng Tan <tan.shaopeng@jp.fujitsu.com>,
        trilok.soni@oss.qualcomm.com, aiqun.yu@oss.qualcomm.com,
        ganapatrao.kulkarni@oss.qualcomm.com,
        Srivathsa L Rao <srivathsa.rao@oss.qualcomm.com>,
        Huang Yiwei <huang.yiwei@oss.qualcomm.com>,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
        devicetree@vger.kernel.org, Ping Li <leeonion.muyu@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797260235; l=3525;
 i=yin.li@oss.qualcomm.com; s=20260811; h=from:subject:message-id;
 bh=lfaFaZ1ZmuoCYCoJBITcs6RxBoQBGwuWNk59RPV/34w=;
 b=DXd/9BbqGwUbf5nsXhsRSRiLdoY7phl7BRltjsy+pJfba7er5Qem6kY7ydnjfw3LZoseFF5aM
 sub/lri/h01AdJUvUlKrvUAE64ox5F6aikPw+ci4wLCQPSyKwyisQxz
X-Developer-Key: i=yin.li@oss.qualcomm.com; a=ed25519;
 pk=e/2LM97aSWGBMrxY240URBi9Zi8/kL5hXgB+VHkYvW0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfX8k2XhHuqMsLg
 vb4Rcq2Uu8FnP0DihRX8vTPwFSx/AcWPsT5vBuk+XO0Ln/CyQuZKvWIEGTuKxnAtmdEBLLGYhOT
 j+w3KRp44zmo/yNuo8zTKUzXZLtOoceAQP7vRVWPBIM8oG1Q/ITxSKMEG3c9L/ctLuWDY1X8s00
 aIog1Ct4t7LPekKY3du/fGs3KaE7V02OdgeIG+4Wc9BWX4J79RLX9OIwT7qc5NzCUiwI0GOMCbD
 xlJfggqJ+CG0njf2gNzTn4/h54B+6H5A+BSr0vtRH9nOQGR0gB5sNY1Sl474VgkYQoUV25eb3qH
 AzwTjJA7fJ6YqIboWaN1Y43cFJQO36Nzl11vt4PKHfW9nh0vyIBQiNSrBW1r83ucbSeXc1+/WJW
 jlInZsVgj/fXL8VLdkNllsW9KjHuZT/7DAAyxYReXf37fQFtufJFeRfvD0V1yOhkq6AVWos1a8k
 MLv94rh9hxfMcHdaTBg==
X-Authority-Analysis: v=2.4 cv=Iv2L47/g c=1 sm=1 tr=0 ts=6b200412 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=Ikd4Dj_1AAAA:8 a=7CQSdrXTAAAA:8 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8
 a=YM9RNYZJZtWq5EK5GGEA:9 a=QEXdDO2ut3YA:10 a=2VI0MkxyNR6bbpdq8BZq:22
 a=a-qgeE7W1pNrGK8U0ZQC:22
X-Proofpoint-ORIG-GUID: bmehyQxhJFmf4H2h5vQh3f3Ui1_UOt5p
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1OSBTYWx0ZWRfX8ChIkQQWgJnq
 u9YxisjovMzAAGc/6M+7bARzvAwKmVlMaJL6Xfw6a9TJ6jYg3rrsOhlFY9jbUiGkP8ePWMz7NAj
 3h2HMVF+dF3skc+G/XHmnlWdfAqrE5U=
X-Proofpoint-GUID: bmehyQxhJFmf4H2h5vQh3f3Ui1_UOt5p
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1011 lowpriorityscore=0 priorityscore=1501 bulkscore=0 phishscore=0
 suspectscore=0 impostorscore=0 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140059

From: Shanker Donthineni <sdonthineni@nvidia.com>

The MPAM DT path only handles cache MSCs. Memory-controller MSCs
cannot be probed yet.

Add support to discover memory-controller MSCs from the device tree:
derive the component id from the NUMA node and create a 'memory' class
RIS, and treat a memory parent as accessible from all CPUs.

Signed-off-by: Shanker Donthineni <sdonthineni@nvidia.com>
[ morse: split out of a bigger patch, added affinity piece ]
Signed-off-by: James Morse <james.morse@arm.com>
[ Yin Li: fix context offset conflicts; use u32 instead of unsigned long
  for component_id and compare against ~0U; drop the arm,mpam-memory
  handling (a phandle to an external memory node), unsupported by
  arm,mpam-msc.yaml ]
Signed-off-by: Yin Li <yin.li@oss.qualcomm.com>
Tested-by: Ping Li <leeonion.muyu@gmail.com>
---
 drivers/resctrl/mpam_devices.c | 44 ++++++++++++++++++++++++++++--------------
 1 file changed, 29 insertions(+), 15 deletions(-)

diff --git a/drivers/resctrl/mpam_devices.c b/drivers/resctrl/mpam_devices.c
index bc8d45a3a392..51cb7e691e1a 100644
--- a/drivers/resctrl/mpam_devices.c
+++ b/drivers/resctrl/mpam_devices.c
@@ -366,33 +366,45 @@ static int mpam_dt_parse_resource(struct mpam_msc *msc, struct device_node *np,
 				  u8 ris_idx)
 {
 	int err = 0;
-	u32 level = 0;
-	u32 cache_id;
+	u32 class_id = 0;
+	u32 component_id = 0;
 	struct device *dev = &msc->pdev->dev;
+	enum mpam_class_types type = MPAM_CLASS_UNKNOWN;
 	struct device_node *cache __free(device_node) = NULL;
 	struct device_node *parent __free(device_node) = of_get_parent(np);
 
 	if (of_device_is_compatible(parent, "cache")) {
 		cache = of_node_get(parent);
+		type = MPAM_CLASS_CACHE;
+	} else if (of_device_is_compatible(np, "arm,mpam-memory-controller-msc")) {
+		type = MPAM_CLASS_MEMORY;
 	} else {
-		/* For now, only caches are supported */
-		cache = NULL;
-		return err;
-	}
-
-	err = of_property_read_u32(cache, "cache-level", &level);
-	if (err) {
-		dev_err_once(dev, "Failed to read cache-level\n");
+		/*
+		 * For now, only caches and memory controllers are
+		 * supported.
+		 */
 		return err;
 	}
 
-	cache_id = cache_of_calculate_id(cache);
-	if (cache_id == ~0U) {
-		dev_err_once(dev, "Failed to calculate cache-id\n");
-		return -ENOENT;
+	/* Determine the class and component ids, based on type. */
+	if (type == MPAM_CLASS_CACHE) {
+		err = of_property_read_u32(cache, "cache-level", &class_id);
+		if (err) {
+			dev_err_once(dev, "Failed to read cache-level\n");
+			return err;
+		}
+		component_id = cache_of_calculate_id(cache);
+		if (component_id == ~0U) {
+			dev_err_once(dev, "Failed to calculate cache-id\n");
+			return -ENOENT;
+		}
+	} else if (type == MPAM_CLASS_MEMORY) {
+		err = of_node_to_nid(np);
+		component_id = (err == NUMA_NO_NODE) ? 0 : err;
+		class_id = MPAM_CLASS_ID_DEFAULT;
 	}
 
-	return mpam_ris_create(msc, ris_idx, MPAM_CLASS_CACHE, level, cache_id);
+	return mpam_ris_create(msc, ris_idx, type, class_id, component_id);
 }
 
 static int mpam_dt_parse_resources(struct mpam_msc *msc, void *ignored)
@@ -2543,6 +2555,8 @@ static void update_msc_accessibility(struct mpam_msc *msc)
 	} else {
 		if (of_device_is_compatible(parent, "cache"))
 			get_cpumask_from_cache(parent, &msc->accessibility);
+		else if (of_device_is_compatible(parent, "memory"))
+			cpumask_copy(&msc->accessibility, cpu_possible_mask);
 		else
 			dev_err_once(dev, "Cannot determine accessibility of MSC.\n");
 	}

-- 
2.34.1

