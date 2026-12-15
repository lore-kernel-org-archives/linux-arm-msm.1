Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343186;
	b=IEKLq22mVXgRueY2utuMJvS+cq8x2301p35eQfOvhmpJg24jCv9TJIOJvzHPcNlik7aE
	 gm+qtDpvJC9Kjwl/uSBSpPNOK5ALBnc0asl9KCV4eJKyGSeV2u5wOkduE+WFBclioTQdk
	 HAd6B23XFxkrOpc5Iq8XgdsMWVoXlJq+DmLBwZ7Vwg+i1GgEMOk+fY7fKykkaPPkiH5F6
	 Cabmfflt0aUHaFuqYHOtJYbMskGD+MQ7cexvpxD7VVgAYOtsteucKh1A4Hqj7CbXLDdWt
	 JgmOxKznblklI95GZ4m+SrZQVxSDvpw4/olFz5gKm55cOP694t9oR2GsTyTjk6Vn+lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343186;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MEUNnepu7On2EVOvKN1c0RDh8FvomX8zt/nprv5y/vg=;
	b=FIzO6HaBF4Q0Ealg2+Bkndnf8DfjC2SqbIhKr1kYESIV7Zqsxr6Uf3QMWEiQpU/0wEmW
	 QGx83G0o1Sl5HkssaXEum1GC38FB9a/e8qkZmu/y5FvhLjUiYIp1Tl7jGT7ePxcQXQ2rb
	 q7ylZF67necvIbrlGohNyITI8bwOxF+OoZR4H9YBzSFzuQdQaEg+ThzBPVJizOiLZ4CSp
	 J0gBpgBv2q+fEksRs/Ym09beWJVIL0AwAEVBlqfOL5cGX1J4NoUD7dOdQLUVRDNaaUM6P
	 nozJ1MWywt0djfo/300bhMzYWHo4fRpz+NLNw+eHi2azPlBfafMtVFxUPmFcv2Q84XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="HctU4X/q";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cu5Gj5dD;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26A8B606A321
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 13:59:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26A8B606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HctU4X/q;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cu5Gj5dD
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1dnI4090919
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 13:59:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MEUNnepu7On2EVOvKN1c0RDh8FvomX8zt/nprv5y/vg=; b=HctU4X/qHQox4zgJ
	0fk8+1xtlpFM62wSbbaVm0l9k32a0vNT1tXEGZEFzlGK2GoXpy3Y9yjRQKdPgK5p
	hznsh6oKBps2USDUSKsx/Qnh1KaYbGOMqA9mzzyAepNm0FDTCsvWq1MSrFUGXjgW
	7KcZ0TUG227xvNQ18OexzJFgPxeXBXxh6+J+YkvHaZqf+3K0fzbxBNcFF2DoxnSp
	azzPX5+abY4RKUMd2Il6zEF5CCT2TF4aFVOceuD0qG3luPZYO7Qj0Rh2htYyex+W
	KZjrEtNu2wNgCCrkX1YlqEhYcX+2hzcTAdOdxWkQVdf77PM+QfXnEt5dA0sFBCzu
	H5fTSg==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr5sbpe6-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 13:59:44 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b4092b645aso844649a91.2
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 05:59:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797343184; x=1797947984; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MEUNnepu7On2EVOvKN1c0RDh8FvomX8zt/nprv5y/vg=;
        b=cu5Gj5dDSYnxpH1BnnVJJOYpSd3E/SJhmCYFgBc0CxzIPjeDpRslC4MYIoIdOUx+Gx
         ddc+gkFF1SfCuCOPQZX/rJrwOVx/barRsVTvjt3w/87eTjVsgW8SGQsWlLOIrzkqUeja
         zgOFaJANv5xmQRXUSvAFpaqN/NhD7P09x3epkG47g2wmpfj0hZTJAtm5xiDrmNZUeuvP
         J90eV6J8skvoYwdkY9xn3Xr1LZE5u3JY0FQbaY1oJVZ6DbM2CvIhmsG4EhtLrmxdWoLq
         8uLJ/iHP8b9vUJGHXUMaSRWVzcrvGHzMq71iV66udhy1TJ0SI/MS5AdTgxnKcvn8c43+
         GrIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343184; x=1797947984;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MEUNnepu7On2EVOvKN1c0RDh8FvomX8zt/nprv5y/vg=;
        b=XtmZgUKkwN2fgng/HjaJTk8Ffc42E/yepcT+0vZGbgYAMn8Gc4uH8d0Dac97ZjiwnE
         9IulzaBI3VjdUQkC1gvgBYRm0u2PwsTGdiv6xjAfF6MQj1fusdsJa1VZHz8V6lqOxLdc
         agpL5ex+NJK8ho5d7l6n0Sjb0PIWu6AZvvsXP7o7BWUKEY2Q0dHQSEPUtNYYVR/sMJpN
         WOM3CLK+95bZ//+HaAwle+LlF3mAiCEMlVkGQIWZG2+rsHhjqMjYxWWgEaodoiI/8dQa
         BEfLq80E+0jO1WWiNMoIGVQhmXF3EiNYlTjO+hXtbZaSOpUiZNcgs1VeWALwnaX+CtXC
         VtMg==
X-Forwarded-Encrypted: i=1; AL+hErG1OMV5yY2A9iavnpC5hFfbHN3OM5XjCeW+v2pWlNLK6jr/ro4iT5FTr1w/h/qCs9inK4iuJM6vE/XpjS+3@vger.kernel.org
X-Gm-Message-State: AB4q+uE5P9WWy1OZzw9t7NDivmLlAvf6wjqmM8VNYJChNBH7TRO0uGc5
	ZlLQacUgoAT9BsCv/jCgiSu5NXbVpKlL2Bc7EyKybJf46edWYyCkl9St+6cm+XcRh4T5fMnrIwG
	ody9xdBdEMKNSMFtV4cuAtECrXlegpLleqLXP9UyqbgxQ/JQPGzGACduDEZuS0aEQgC6r
X-Gm-Gg: AZFdTZcFfiuJmm+6bdN8RCRG5rrMvInonuljG9dSSfCLlOIlGWe0u9uUUdvsxhiImV0
	lkm5jzdFyZrt3hWNqvkJNmt2NTfvFdv0FZeHkEXUUTUWAtXPbnvCj1QhEvjfDm8ZhrCCbG0LO1/
	dgjtKoDGcOxfTCLIEEfFbAeZDne2P+3ximfAKpQDCGglBYJlPbTkSJJh73Iv+xlFLwceWbni+jB
	sk5s/q2VszNPkFhY+XeuIhYQmY5BRum8b7VcQE6LvxwUEIuOpDkWHyOEk4rH7ztlV6qwOd7weUI
	dXvM94zqFuZZHKvwsXlywLAXmJXL2v714eRzVRlXMpswahNFpS/ogEXojoROBydZCNCKfzdQjin
	u6sz2ruv5yJPuoeMy5Y8KD1caJFadEMhRg46xxNiz5N+I35Pzzl+MjSLy6OZZ9zp+qaVZUD1160
	Myn6WZhwUs6yQ+
X-Received: by 2002:a17:90b:4794:b0:3b4:f260:72de with SMTP id 98e67ed59e1d1-3b93141a189mr1548012a91.64.1797343183928;
        Tue, 15 Dec 2026 05:59:43 -0800 (PST)
X-Received: by 2002:a17:90b:4794:b0:3b4:f260:72de with SMTP id 98e67ed59e1d1-3b93141a189mr1547988a91.64.1797343183373;
        Tue, 15 Dec 2026 05:59:43 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934dbbe5esm4318857a91.16.2026.12.15.05.59.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:59:43 -0800 (PST)
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:28:48 +0530
Subject: [PATCH v7 7/7] mfd: qcom-pm8008: Tolerate missing interrupt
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
Message-Id: <20261215-pm8010_i2c_support-v7-7-928aeadb71e7@oss.qualcomm.com>
References: <20261215-pm8010_i2c_support-v7-0-928aeadb71e7@oss.qualcomm.com>
In-Reply-To: <20261215-pm8010_i2c_support-v7-0-928aeadb71e7@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Dhruvin Rajpura <drajpura@qti.qualcomm.com>,
        Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com>,
        Burke Cates <burke.cates@gmail.com>,
        Christian Cortner <ccortner@gmail.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797343143; l=4642;
 i=kamal.wadhwa@oss.qualcomm.com; s=20260406; h=from:subject:message-id;
 bh=bzuras7slVysESv2t+Dvtqwt02xmmwE+qu9M3jJa0No=;
 b=FkCsTbDU8T6YGdONn1oLNck+tCVIw7IAU5y0VFelsf/CsFhxCqhikwfCCiPbeW5aEga9QfP2W
 xs8CmIOJatZATmBAsdD/qHoRw4cw76yxtF5NQkI7vGsjOxKsDx3heWJ
X-Developer-Key: i=kamal.wadhwa@oss.qualcomm.com; a=ed25519;
 pk=ylH1NxUZkBpYsmww89g6zVxpS0q8qthtzcORkYxn/Ag=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX1mUrrscecplW
 W2sxllc5JmC4p/FsmTseYEThLjca0BhTMhRSCMbd0EDCBTWG3BZyD9/P0EPpri4FbBl21WnWsxS
 MakhGhbOro5aylkV7XOxzL2wvceKZOc=
X-Proofpoint-GUID: ZcWLNa0leuvkqfbnPbRYLHgml7ecRcvZ
X-Authority-Analysis: v=2.4 cv=N8S8hG9B c=1 sm=1 tr=0 ts=6b2147d1 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=lbcZtXRpr0qBkvjFNboA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: ZcWLNa0leuvkqfbnPbRYLHgml7ecRcvZ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfXz3RE4FU1boOA
 UhdT+g1rKNYe4021WEyZqrmCzbTFFexmK/Uu7i8pK3ZOoTBYsUI+jnwdpQ1+AXugk8Heaqp3kIU
 9XXdqWzwsQI3YdfK3WnaQVheBEZfYZ3Nm07DMmr7lxVguNBXyWzCIo2K7QssGsf6cVKOk9rfBCX
 xKS8NlSWGWXM1xHN8DRagUtOtFm/QiitGdbOdLz6V11PLhdjc7JntKovRP9DZusAfU2gsVUKsdb
 L1ofZq/uanlUYhvyDh3xQIwKpoALmHpMDxSOXVx2JkN9i4hNcdhR9e2RWigZwpSYwHmFumORfMN
 Gc6Ngi0f4dEJ+gFj8Yn0eYA0olSQo8tQfbGiOtPLev1daHsIKLF4yMzwm2jmJG2URy6ZOoqVTad
 2Z0+bnJpYzWGD5hGuvgzwEvlMgghOs/ZbU7b0IVt3f1i7OkRbtn7lchrttw4ytScaGewnCrjA97
 bzm5Anp/yNtvTZ64UGw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150055

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

PM8010 is often wired up with the interrupt pin tied to ground. Only
register the IRQ infrastructure if we have a parent irq.

When there is no parent IRQ, also skip adding the qpnp-temp-alarm MFD
cell and its IRQ resource, since that cell depends on the IRQ domain
created by pm8008_irq_config().

Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Co-developed-by: Dhruvin Rajpura <drajpura@qti.qualcomm.com>
Signed-off-by: Dhruvin Rajpura <drajpura@qti.qualcomm.com>
Tested-by: Nihal Kumar Gupta <nihal.gupta@oss.qualcomm.com> # Glymur CRD
Tested-by: Burke Cates <burke.cates@gmail.com> # ASUS Zenbook A16 (UX3607OA)
Tested-by: Christian Cortner <ccortner@gmail.com> # Asus Zenbook A16 (UX3607OA)
Co-developed-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Signed-off-by: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
---
 drivers/mfd/qcom-pm8008.c | 82 ++++++++++++++++++++++++++++++++++-------------
 1 file changed, 60 insertions(+), 22 deletions(-)

diff --git a/drivers/mfd/qcom-pm8008.c b/drivers/mfd/qcom-pm8008.c
index e127b6fce849..968af642a934 100644
--- a/drivers/mfd/qcom-pm8008.c
+++ b/drivers/mfd/qcom-pm8008.c
@@ -208,6 +208,14 @@ static const struct mfd_cell pm8010_cells[] = {
 	MFD_CELL_RES("qpnp-temp-alarm", pm8008_temp_res),
 };
 
+static const struct mfd_cell pm8008_no_irq_cells[] = {
+	MFD_CELL_NAME("pm8008-regulator"),
+};
+
+static const struct mfd_cell pm8010_no_irq_cells[] = {
+	MFD_CELL_NAME("pm8010-regulator"),
+};
+
 static void devm_irq_domain_fwnode_release(void *data)
 {
 	struct fwnode_handle *fwnode = data;
@@ -215,20 +223,51 @@ static void devm_irq_domain_fwnode_release(void *data)
 	irq_domain_free_fwnode(fwnode);
 }
 
+static int pm8008_irq_config(struct device *dev, int irq, struct regmap *regmap,
+			     const struct regmap_irq_chip *irq_chip_desc,
+			     struct regmap_irq_chip_data **irq_data)
+{
+	struct fwnode_handle *fwnode;
+	char *name;
+	int ret;
+
+	name = devm_kasprintf(dev, GFP_KERNEL, "%pOF-internal", dev->of_node);
+	if (!name)
+		return -ENOMEM;
+
+	name = strreplace(name, '/', ':');
+
+	fwnode = irq_domain_alloc_named_fwnode(name);
+	if (!fwnode)
+		return -ENOMEM;
+
+	ret = devm_add_action_or_reset(dev, devm_irq_domain_fwnode_release, fwnode);
+	if (ret)
+		return ret;
+
+	ret = devm_regmap_add_irq_chip_fwnode(dev, fwnode, regmap, irq,
+					      IRQF_SHARED, 0, irq_chip_desc,
+					      irq_data);
+	if (ret) {
+		dev_err(dev, "failed to add IRQ chip: %d\n", ret);
+		return ret;
+	}
+
+	return 0;
+}
+
 static int pm8008_probe(struct i2c_client *client)
 {
-	struct regmap_irq_chip_data *irq_data;
+	struct regmap_irq_chip_data *irq_data = NULL;
 	const struct regmap_irq_chip *irq_chip_desc;
 	struct device *dev = &client->dev;
 	const struct mfd_cell *mfd_cells;
 	struct regmap *regmap, *regmap2;
-	struct fwnode_handle *fwnode;
 	struct i2c_client *dummy;
 	struct gpio_desc *reset;
 	unsigned long pmic_type;
 	const void *match_data;
 	int num_mfd_cells;
-	char *name;
 	int ret;
 
 	match_data = of_device_get_match_data(dev);
@@ -255,6 +294,19 @@ static int pm8008_probe(struct i2c_client *client)
 		return -EINVAL;
 	}
 
+	if (!client->irq) {
+		switch (pmic_type) {
+		case TYPE_PM8008:
+			mfd_cells = pm8008_no_irq_cells;
+			num_mfd_cells = ARRAY_SIZE(pm8008_no_irq_cells);
+			break;
+		case TYPE_PM8010:
+			mfd_cells = pm8010_no_irq_cells;
+			num_mfd_cells = ARRAY_SIZE(pm8010_no_irq_cells);
+			break;
+		}
+	}
+
 	dummy = devm_i2c_new_dummy_device(dev, client->adapter, client->addr + 1);
 	if (IS_ERR(dummy)) {
 		ret = PTR_ERR(dummy);
@@ -285,25 +337,11 @@ static int pm8008_probe(struct i2c_client *client)
 	 */
 	usleep_range(1000, 2000);
 
-	name = devm_kasprintf(dev, GFP_KERNEL, "%pOF-internal", dev->of_node);
-	if (!name)
-		return -ENOMEM;
-
-	name = strreplace(name, '/', ':');
-
-	fwnode = irq_domain_alloc_named_fwnode(name);
-	if (!fwnode)
-		return -ENOMEM;
-
-	ret = devm_add_action_or_reset(dev, devm_irq_domain_fwnode_release, fwnode);
-	if (ret)
-		return ret;
-
-	ret = devm_regmap_add_irq_chip_fwnode(dev, fwnode, regmap, client->irq,
-				IRQF_SHARED, 0, irq_chip_desc, &irq_data);
-	if (ret) {
-		dev_err(dev, "failed to add IRQ chip: %d\n", ret);
-		return ret;
+	if (client->irq) {
+		ret = pm8008_irq_config(dev, client->irq, regmap, irq_chip_desc,
+					&irq_data);
+		if (ret)
+			return ret;
 	}
 
 	return devm_mfd_add_devices(dev, PLATFORM_DEVID_AUTO, mfd_cells,

-- 
2.43.0

