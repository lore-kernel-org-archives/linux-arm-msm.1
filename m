Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796108533;
	b=BmlDTVcx2XfEkfA/hYWsi6zihhdmRvQ9wOC/+bc42JEd03lCO9p+NIO9FP3qrSwRW4m8
	 KZ2krULFe02IS4VzWBE+jQf5aN3L4f37c1vHRif4VKS622BrONO5cNmvUHnouifoKDAOp
	 CYyvWLq4rnnHe4sKlhqv1ZoyxREV/EAinmBvnkwzSa8Sm8pUVCP0JQLoDCOJcPca9kG1W
	 5jvcS384nHZCq7PSUJhLgBDWgxcxPuM9rpajXCbVTZi7Ri0PWqlLpjYd7K+65tp1gi+Lb
	 zXmRuDTjH2TryUJCItt/JDxr7GxLibMaOcmhv4KAj2X4CNzxE4cOwn2jiiSzeKKldaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796108533;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=eXV5hQzho7vSTHrwnFPeKM/ZEfgjhn/he+uH1IoZ6vI=;
	b=tbYh1WalKAgUfher39cQmvyQfTBOLggvVMNWbpnXa1luXnvOCCRAcGE5fb4qIPEw+sQd
	 avbMckYV6NAOH28uQ6k8ibzv7jqSeOjweu0QWXLhP65+0LCC5IZmKNmN7Lw0M7fzzFlYY
	 DZrQpdfvDVCKJ15CfxA4jbXbMfsnsHTYVoKdwYN6TX5BLUPuC+OgSvJQ4VFkP9M/wdgx6
	 d8bBSF09IQO9iFTYKRh5HnOCYZ8BpwJrIJSdX2wR+2NXRbSCcgAc714Epd5Ppr0oF9ssj
	 fCHpconGf5YB2Hp+zyGrYMTCQggSbnQws6YwISMB/ngE7gqnrMiJOWgTatwGZaQN1zw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RIWksqwx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QPFkR8f4;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E515D606A330
	for <linux-arm-msm@vger.kernel.org>; Tue,  1 Dec 2026 07:02:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E515D606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RIWksqwx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QPFkR8f4
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B14u1GF742532
	for <linux-arm-msm@vger.kernel.org>; Tue, 1 Dec 2026 07:02:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=eXV5hQzho7v
	STHrwnFPeKM/ZEfgjhn/he+uH1IoZ6vI=; b=RIWksqwx9U5NrdBzb27MD6BK3Ui
	FBe2wY+PS6a2pPNOVlMlOXKH1enk8C4eKs/fDg/bMDTN17bWuAtypvf54s2i338W
	c62JvIHG0nCHNDeQV22aJ4/RydlsLtqky6u/fg7cN7aP9kd+gC3W6wWt0sXmbccy
	3BAsOYDdLEKe/7h6XoZSJ6THjrY41A+jmtRLNe1PZ909z2gP3mqktaIokXVq+GsM
	YECpyJOt9wmZUXNUtSDin6kz5eatNkrB0j15DAhWjACTC0ARP41CBGmPF2YI5PcQ
	Wyxl9c+9aDv9K79rgOtnIEaRagw3m75KsWMSbCyzkAngFOr7o7SCZQKi12w==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9qn4rf1a-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 01 Dec 2026 07:02:11 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f02c63901aso103987865ad.3
        for <linux-arm-msm@vger.kernel.org>; Mon, 30 Nov 2026 23:02:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796108531; x=1796713331; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eXV5hQzho7vSTHrwnFPeKM/ZEfgjhn/he+uH1IoZ6vI=;
        b=QPFkR8f4KtaGrBjD+OcqJQ9qHH9xLcfeKK8p6SDIfEYOD4GFgtAIRfEZRJG1idS82Z
         MYAGKqoN6khlYc8/BguCZjxjjZAdIo+ADuhs+Rw8f+9f3drcHTp08oRbG0JC+HE+Nq5R
         Vz5MbpGHo+PwG4UtAOrJUU/9xxpQfNlhj/0rHF8LF/sR3Lg6h2mv6e2SEScnYC6ZsAW3
         3ZZvCsFk0msI1DAABmucf9bnzHgNTAuQGa7tDajlclTlvZZ19swHbfxIjNnGOyMriWxD
         4cbUDsvIkuqU70/mBpPHSa4q29PTj+P0CKDU8g1Emrla1S+O+EohMUQ0th/qN7tO/p5c
         XdIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796108531; x=1796713331;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=eXV5hQzho7vSTHrwnFPeKM/ZEfgjhn/he+uH1IoZ6vI=;
        b=y4G18Fw5KFyR8oUw68ZldSBtNvQ6j3qG/eg0JQP+9EaBIxVb1ExfBFntxzef/HIx3a
         Mfi0XW15IyKmCWMIiz1Iy0rW+QhHUlkxUY67DWAgbddcSfKgt47il3o2oLPJibR7fiWs
         IVWPtsZkqmTvIKjPQMtp3G0OAc4Dn0P95TwlNniFjmGtoR7H6XA1DE/FQTArUvNeTbeV
         +steHRPAM/jAVVhdEfSmQhgQsJfUKuvduDy05C/QaGKYCQPVlVHdob8ptKghFUelM0CC
         jcgGaITN2903ZL3LJUMMlmUSx81DKAl3s6WzQkuGM3Y/N0/mFTNcfbx5PKmQj1csoAa0
         zjpA==
X-Forwarded-Encrypted: i=1; AL+hErGzL68hO0+sodCjo39EflVJxTx6hIYUpBKQCHTaXh7B7a3uVMnSIqjrj9O9v/duqOKcR93HQKBNf0m4HffN@vger.kernel.org
X-Gm-Message-State: APuU4Z/zbpwaIgTrsH/iqJgYTPkqHJ+IJRX6jCwGMWp3ExEImwvkxT5h
	f3t516EJHrgLADwEfpJhtgRtMtW169UEgrQy0nK/oZLMeeC2VjZLGs8/AOnwDHiYsLSSJ/xuOqz
	J0dudndBT9ijchneus+uxAXCaYABA+pc3IC/o3OhoeOIeJSgh8US5kxMJ3JK9qWNxbPJc
X-Gm-Gg: AZFdTZcVsaumt2KxlKE3wZiAEPcz2oXjomkcteYGeca4XXkUh/Ghw1Q51ml8BgnHxPD
	XrRaJAR4Zz9uqz0FvKJ6oEiZiKdDMbjxQ8gW2c9/OlOZM/tt1ePja9V8R5nG7FAwLipYDTam73W
	EhSaEanjU41Yqvnm+z0Sp9yWW3q3V3V04+Ik+Hs5akf5x77HuiQiShPW51VS46Rp3+i3Qk1KyIr
	OiTYWBRnf2tXESVUG3Yvj7k+wxyJM8pg7viVaUG1QtCGGXfdjYwQvSw9QCOU2P9zNVSWjDEwI7y
	a7dgEYMNZtShpfpVMKBkmNDiOz/uVUbWPlt1gVUKLX5nLrIU7LagcNWOuV8cB+mbM2v98wvloBg
	lCLkRZssKc+xCy6PvJAmQkeFjbzK3auwl42akjoJxROOcvm5UCi7lmQOj7YnKmJiCYs7kvTL/hh
	nNPV6vYWShHrLw+UfFZZ1SlAESpBJAA/tm
X-Received: by 2002:a17:902:ce82:b0:2ed:69b:9e76 with SMTP id d9443c01a7336-2f03f1a1aaemr384850065ad.28.1796108530802;
        Mon, 30 Nov 2026 23:02:10 -0800 (PST)
X-Received: by 2002:a17:902:ce82:b0:2ed:69b:9e76 with SMTP id d9443c01a7336-2f03f1a1aaemr384849595ad.28.1796108530260;
        Mon, 30 Nov 2026 23:02:10 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f08d73dfe0sm141371245ad.69.2026.11.30.23.02.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 23:02:10 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>,
        Mathieu Poirier <mathieu.poirier@linaro.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
        Anurag Pateriya <anurag.pateriya@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-remoteproc@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH v2 2/8] remoteproc: Add cluster field to struct rproc
Date: Tue,  1 Dec 2026 15:01:31 +0800
Message-ID: <20261201070137.360878-3-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201070137.360878-1-shengchao.guo@oss.qualcomm.com>
References: <20261201070137.360878-1-shengchao.guo@oss.qualcomm.com>
X-Mailing-List: linux-arm-msm@vger.kernel.org
List-Id: <linux-arm-msm.vger.kernel.org>
List-Post: <mailto:linux-arm-msm@vger.kernel.org>
List-Help: <mailto:linux-arm-msm+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arm-msm+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arm-msm+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arm-msm+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAyNyBTYWx0ZWRfX8NNlu/SM4OcI
 SB7bEX/KNX3pQzydbOLNM7jZLSZ92Gn9LtsS8slXeWcYvadSn4P3u7EqJX0QaYcAVfip0+qoVCN
 3dQlk8VeRPd+wte7SZXEfQUtWK5GfSUVAr1Jtt3187SLVEz4xXX9lAHaf7c0YTe67qmKHujm3X4
 fmKJ5CG9LY9kZLFmMoyOxHngBXTzsUuBWlmetEhGohCRsk3Xd5uG8L7KKmnT/w+eLOwK8b+npt8
 nnbIog3kcXUW2JYyc81TgQ44yfVk0ew2ZpG9L1Z2k9j0UIUSffO2JJEI1panWJIEasTB1dqIp39
 qVYBfF/R8TSjx0yAVru8fXqmMb6/1pgURaOOOtt1s+yKHdkGIbmcNipJo9e1BY1/6ILNr1er/S+
 HApBKCur14ZTB86Am1kUpAa9+NNPTLS+N+HWgPuAuyckgz9izKDlXV9vwSyW0Ug9CiM5wkFZ9Ra
 LJS8dpmcPByfgdSQl1A==
X-Authority-Analysis: v=2.4 cv=JoBkP84C c=1 sm=1 tr=0 ts=6b0e70f3 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=wfuvY1oYJVSYwsIiQWQA:9 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAyNyBTYWx0ZWRfXyo0grNsgRHn4
 GDOgWhdp3nzk/iTmz26Loi6mX5mFC6pqILwUwreaq24uhV8xWdBV4r+zGeDviL2XVvK852I3MKw
 KehdNpxMyNRQp32GzYqfjVPNWHTarz0=
X-Proofpoint-GUID: JziqwGlUcq6mt397fiyRkl6e82wmsKCk
X-Proofpoint-ORIG-GUID: JziqwGlUcq6mt397fiyRkl6e82wmsKCk
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 priorityscore=1501 impostorscore=0 clxscore=1015
 phishscore=0 suspectscore=0 spamscore=0 bulkscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010027

Some Qualcomm SoCs group multiple remote processors into a cluster
(e.g. Nord's ADSP0/1/2, which share HPASS-domain PLLs, AG_NOC, RSCp
and other resources owned by ADSP0). Firmware on these clusters cannot
tolerate the peer-shutdown notifications that qcom_sysmon and
qcom_glink_ssr send between independently started/stopped remote
processors.

Add an opaque cluster identifier to struct rproc so that those
notification paths, which live in different subsystems (remoteproc
and rpmsg), can recognize siblings in the same cluster and suppress
notifications between them, without introducing a module dependency
between the two subsystems.

Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 include/linux/remoteproc.h | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/include/linux/remoteproc.h b/include/linux/remoteproc.h
index 165ba8fc1d88..5fbb9f69afa6 100644
--- a/include/linux/remoteproc.h
+++ b/include/linux/remoteproc.h
@@ -263,6 +263,8 @@ enum rproc_features {
  * @cdev: character device of the rproc
  * @cdev_put_on_release: flag to indicate if remoteproc should be shutdown on @char_dev release
  * @features: indicate remoteproc features
+ * @cluster: opaque identifier shared by remoteprocs whose SSR notifications
+ *	     should be coalesced (set by the owning rproc driver), or NULL
  */
 struct rproc {
 	struct list_head node;
@@ -309,6 +311,7 @@ struct rproc {
 	struct cdev cdev;
 	bool cdev_put_on_release;
 	DECLARE_BITMAP(features, RPROC_MAX_FEATURES);
+	void *cluster;
 };
 
 /**
-- 
2.43.0

