Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908075;
	b=wOywvcYGW0OSyISgAw74OBO60GdkMOvqlxJriCLr7X/ddRaC5/WXtQD0gYpZxWq2ZnXu
	 F9KwsaCd2M1NyyyxsfiUPLugJDQP22yIhplUWrzpQ3E07ri7laH2cBub7K/64YyGKLLto
	 A+95xwJFpr/LkqQqiOOheddFkSbIqgKpP4/3vqSEOEyqa026gE1yNj/IY+pkCy6Ah3HGt
	 PNzPBeWysnooU2K0zkb7qvfIurVesEYiGA0tSJDM76xvcfcLWRtwWfyAaUfD/Hh9uqcbX
	 yM/COieKQdGZ9IAqFEeMCGAiEb6pjp0U9F4PHloNxmCcgZ1Rw6VM8p9T9ihQUk2Hrfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908075;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=29ArOFwI/mDFBj7aWTHjjcEr4ZuTs6Jp8b6gBFhtJVQ=;
	b=xu5rbhBqQmVBmgY/AiaBXwhofWb6Y3ZxJbXAKNn0Gdovi5dwM5e/mfU0lzZiqQ41vzMO
	 QrMqTYI2abPNmk2sR8MMMvuoGsg1Ghi9KkqmYt6OTSz89G7LAUvoUdGn7m/OYX+Zptse6
	 raUCeByttFr0Kk6VMh7f+d1+KX2uOMR+cyxqrnO2ZtS7qok6PK2Bozfgaqh2rLDPrfLsk
	 jFySKaze3vXNMF+67WpUYgKNBB1LoAOryjHM8ORGJk0TwQlxTVGaDrIJhiSriCi46PN84
	 Ov2KlyJR5ppiItmPFuDZHCjbXJv6n9BUWA2bzgSBcm5PWVUbXcM9rUqK5au8TUTjb2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SEsSPEyD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fJ6pIEFC;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 462E7606A31A
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 13:07:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 462E7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SEsSPEyD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fJ6pIEFC
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAASfpS2397350
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 13:07:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=29ArOFwI/mDFBj7aWTHjjc
	Er4ZuTs6Jp8b6gBFhtJVQ=; b=SEsSPEyDWEmsjQNVtYjH/r7scLQaD7mktPX45t
	3UmE3hpp7r59jAlIojqrVgHcpnshv+lCXLMcl90OtwquhvwiQiXLcf+lqfTPyXF0
	a8kKwt/QEo6MuQgGWPop/tO+QFIKFF6SDY1/cbusOY4t018j+Jihzdl69+eXKZAP
	N6N532qpwa87LMMfBHvD3na4zqn8wFHFA60QRH15/XhtFwybKZau9WhVONKfF+mN
	oZiQNpejqzGyWVfJ2dPuxN4JeWZap57eorkNxQnQRzSLrrQVkdE+x3VuDSIl5rbz
	rZnYNWkxK9vATxYg7MftfLU4ctGwujE0w14mxBbQPWYsIHRQ==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfn2n9skv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 13:07:54 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-99077a0be0bso390076241.2
        for <linux-arm-msm@vger.kernel.org>; Thu, 10 Dec 2026 05:07:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796908073; x=1797512873; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=29ArOFwI/mDFBj7aWTHjjcEr4ZuTs6Jp8b6gBFhtJVQ=;
        b=fJ6pIEFCB/HEwP+GkjoAEpXPEswDg8BBYZfRBxFn/mkhzxcBYahomqembb+SQ/m1bf
         UfTcuLfq9OP/1ZJaykuwKSsjr3KihcJz8RWbiQ61iN07+bH/8obSKp4lfePAcrgtMy4t
         kXY05imCA3ztHekHonajMg9ywLcvURFqSR4vkRQ0ZZD0k8L0lOZKx53Ao+nySTr2vOTA
         GDhdcy9oBOeiyfVLej311B/YVyPeH0o4UXLxdgOB/NkvkzQou20oFesR+WZ49RVSKsPP
         U9U1VMM8Hl8LuUYawen/qhB5u5BOz4UwuO1s5BeDkhvVXTw0VmGDk2c/c1IrmJBTB/CS
         X4bg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796908073; x=1797512873;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=29ArOFwI/mDFBj7aWTHjjcEr4ZuTs6Jp8b6gBFhtJVQ=;
        b=k6MKDfsnAlBczCtL4qJVbHc97nqLSM1lM+8OG/14cA8q8VP3BKBSH6ROWwTTPVEO3i
         jappjmBnpvBESRsmLp6V/4alQfY9TEzYwY+kKQN0F5MWt49coHKbybY+9KYsndjF24w/
         XHbSKyscRqWXdhw/1DhPf9SVibxtkuUTf2OsKYULYaW5A7yXXhIb41to0gm5l/YO0YmF
         PREjpW+9cqo7nhLULjGUSQGCbLGEa8+STLxQ3d/KHSpQhifW+9ElTosDd7uzF426u0f0
         CrBbyo6k/hdeBymidcxr3hiqwy2WoKJGV7QZLi2kpamsGqNtFC2rQY4i0/iASuTsbIQv
         SGiQ==
X-Gm-Message-State: AB4q+uE6U6P2hhZmZObGQQub55iHBlvkZFWzm8ciAKtyI6AAOu4MlTa4
	nYJVZ5AnGvW/CPywc6PY9cAV9kWT1E1SodiUHFwrnkiM/jiisNuNcQYl0oTDDTpfE8y/gRgSxWS
	s4Pw0XL4DxWR6ljVtvxUKBlsXDkZxi8Ewd14ZDhZBUB8bijR7J7wH4uBKVQjFeyFFKoAw
X-Gm-Gg: AZFdTZdU+Ttb0c2yE+cyRcPrsa4GqaATMjCpY1fuHsusc9hNl46kezTloCxpo0JBKKK
	8e2SVmg8TsdjITOQizLHFnbS5ZGMIBUPmnSCR+T+zGzCrIFjpF1cfVYWkF5XXaBg23SbkyyzLv0
	PDOIVfF3sQb290XxzyVdlr07aP7I/KpWCxfWfuDE0qpd3dAz8D5tKs8KXgb+LAoQ4ek0cVXw13H
	UCrffg1GGJFB4LZUw+WyTrP/bh64N041wtGCEWqc4V9+bk85u+5ji0OJIgU/fMawEU3dg/sfQQk
	JzbfRYNoeBv4cBXJx601dGQ81F5i3iMiysPd5/YH9gpB2f+nUTzfnnQGgoupukDuC9KtHaLXbTS
	D7pN5AgSOA+bQGEaAEJxbUdLp6jYVO0EtoYvP7rHz8wysWdL1TH3XHYc=
X-Received: by 2002:a05:6102:6046:b0:7db:dd6:36c3 with SMTP id ada2fe7eead31-7db48f9822cmr3086263137.15.1796908070664;
        Thu, 10 Dec 2026 05:07:50 -0800 (PST)
X-Received: by 2002:a05:6102:6046:b0:7db:dd6:36c3 with SMTP id ada2fe7eead31-7db48f9822cmr3086022137.15.1796908065363;
        Thu, 10 Dec 2026 05:07:45 -0800 (PST)
Received: from [127.0.1.1] ([82.77.161.26])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1fd426ecsm19626195e9.1.2026.12.10.05.07.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:07:44 -0800 (PST)
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 15:07:36 +0200
Subject: [PATCH v2] spmi: pmic-arb: Fix the driver data used by non-data
 commands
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
Message-Id: <20261210-spmi-pmic-arb-cmd-drvdata-v2-1-5aacb99d9713@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42NTQ6CMBCFr0K6dkhbAkFX3sOwKO0gNZZipzQaw
 t0teAEX7yVf8n5WRhgsErsUKwuYLFk/ZZCngulRTXcEazIzyWUjBJdAs7OQpUGFHrQzYEIyKio
 Y8KwEVrzlTcVyfw442Pexfet+TEv/QB33wT0xWoo+fI7zJPbcPz9JgACJNeqWV3Xf1ldPVL4W9
 dTeuTIb67Zt+wJDNeg32wAAAA==
X-Change-ID: 20261102-spmi-pmic-arb-cmd-drvdata-fe9a1e308063
To: Abel Vesa <abelvesa@kernel.org>,
        David Collins <david.collins@oss.qualcomm.com>,
        Stephen Boyd <sboyd@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Dan Carpenter <error27@gmail.com>
Cc: linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        stable@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=2158;
 i=abel.vesa@oss.qualcomm.com; h=from:subject:message-id;
 bh=3xWhFC8kcNvuxKqHM1HIwvf2orrJ/neJn+nglZ+5Mbo=;
 b=owEBbQKS/ZANAwAKARtfRMkAlRVWAcsmYgBrGqQeHLN0R7ADk12xy2Nfjkcph4YGoN5x7g1zs
 qmLXDV4SnyJAjMEAAEKAB0WIQRO8+4RTnqPKsqn0bgbX0TJAJUVVgUCaxqkHgAKCRAbX0TJAJUV
 VmfzEADC4bJPQyyJhRwarWCrpmANiV0qxvytZbIK5k6wV2fTUSsRnDMv+Du5jGtnzmPQtxK/xJ4
 hgDH1uligRvEMwnIOMmGZ607LZdXOyLuVd1GZ6uA/zoAhOmjMTEuRaE02MAl2EXYVk9thY0JR/8
 6vCRI/bUYPj0c5Hvvbd59luahJSChT0kEJ4qF/DAAEipWajdqjDENf3Z6rUsjSNvQzaqbsjU4LT
 RljQt9F50meG3NFKNH8Nu1F4a88oWe6wEw8dIkhaUt6YpuJY5WfUTA6o7j48KxMJY/7opP8a9vU
 qyOLbCIQu7WrkciB10W9qeDGFzmreXjcXlzsAVF5QXZ1xbaccj1Yc10VndWsps7RnvWWG0/lc3E
 GW6qd3ZfHy0F8ywEi8AoOHj6MeU1jMPHGm7itMgrc+5PDbLEmnFANCHIf+ee8z8D5QBvMagNPLV
 M6DOwdj9XfvkQ/+1eiSSJZrQPxkD3yQVDxPZYBxhkg4Zo+VpEGZcsrVrMLZvJxZtGMAUmC0Yi/k
 za12ivMC0sCdtLxvFiPBI8ieGrsVj4Nx1whNCb1FqLuyPY087acOpaUkDzeG+h/O7ec5evFBnij
 9mDBgl8FWyr+Cp5vJz57+gRdOBHKK57XPcNkNWjP6Ulq0nMkE6fuwTTh7TrLpXzLiuGRPjdzWxO
 Ygs+sG1gfAdyCSg==
X-Developer-Key: i=abel.vesa@oss.qualcomm.com; a=openpgp;
 fpr=6AFF162D57F4223A8770EF5AF7BF214136F41FAE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1MiBTYWx0ZWRfX82CQrWAI/nCa
 rSlCmjb7z660FT8OeaoKjjbRAAybVFQIotVUdO1tsRQG3j0T2r8UcSd3Ylq1ZOqf9siNH2m9H9R
 Z5FbLNNnHVPDARSz/TixnvSWRSxxh18ZmqXrhCrGWVRfK3hVbfwUz6Zq0XkRkHYwqrCA+uAalHF
 V/0UeSekawYVyibxIiET9NCm534RBA2VTM8PUJC1XEaSzTLT3ZBR3/5mLm5B4BOHz678/IXCidI
 JWOrrS48fBxjyMI2iz/GMtSaxcGJ184I6zCF03MHCPVlI+KVseUu5cjjH5uYeAcDvnUi2z4BVTp
 WxxbkDWV0wSRQI6vwgE4l+ZTs6J83fghRmLmfYCs34sVqoe3szr2lEsBTpYZCtkvgjpmtC68u0M
 IPtX1o5iAFEFrgLN04l2O0+Orc+PywGiWD0iv6YM/IaYvgYKNwx42cnViKUG+wKex7KEQd+6jtU
 1qow6LXcFdMCrtVNsSw==
X-Proofpoint-ORIG-GUID: 7VstokWnpjEEFjFkLcb6fvB4RFe0camy
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1MiBTYWx0ZWRfXw5bMWxfmbmWE
 yqdL9T1BHPaR2ECAjlk51clEI4OL+aD/y1s+8YQp4vZMYXsvJiAWMijg6zNom9z8GcVZewx8nWP
 q37WE6n4+G5VBA9A5N7d+8yoM+vRyzQ=
X-Authority-Analysis: v=2.4 cv=dd4VTnXe c=1 sm=1 tr=0 ts=6b1aa42a cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=c92rfblmAAAA:8 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8
 a=IpUHLytmkc9unzF9JKsA:9 a=QEXdDO2ut3YA:10 a=1WsBpfsz9X-RYQiigVTh:22
 a=GvGzcOZaWPEFPQC_NcjD:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-GUID: 7VstokWnpjEEFjFkLcb6fvB4RFe0camy
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 phishscore=0 adultscore=0 lowpriorityscore=0
 malwarescore=0 impostorscore=0 priorityscore=1501 clxscore=1015 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100052

Since commit 02922ccbb330 ("spmi: pmic-arb: Register controller for bus
instead of arbiter"), the driver data of each SPMI controller is a
struct spmi_pmic_arb_bus, which points to the arbiter. pmic_arb_cmd()
was not converted along with the other controller callbacks and still
takes the driver data for the arbiter itself, so a non-data command
reads ver_ops from the wrong structure and calls through a bogus
pointer.

No in-tree driver sends non-data commands at the moment, which is why
this has gone unnoticed, but spmi_command_reset() and friends are
exported for any SPMI client to use.

Get the arbiter through the bus, like the other callbacks do.

Fixes: 02922ccbb330 ("spmi: pmic-arb: Register controller for bus instead of arbiter")
Cc: stable@vger.kernel.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-29e1d31a-8d20-42c9-a5b3-41a90553d799
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
---
Prepared with help from an LLM-based assistant.
---
Changes in v2:
- Rebased on next-20261209.
- Picked up Konrad's R-b tag.
- Link to v1: https://patch.msgid.link/20261102-spmi-pmic-arb-cmd-drvdata-v1-1-2e5ec8035b85@oss.qualcomm.com
---
 drivers/spmi/spmi-pmic-arb.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/spmi/spmi-pmic-arb.c b/drivers/spmi/spmi-pmic-arb.c
index a7293fbec729..80107f5e3579 100644
--- a/drivers/spmi/spmi-pmic-arb.c
+++ b/drivers/spmi/spmi-pmic-arb.c
@@ -448,7 +448,8 @@ pmic_arb_non_data_cmd_v2(struct spmi_controller *ctrl, u8 opc, u8 sid)
 /* Non-data command */
 static int pmic_arb_cmd(struct spmi_controller *ctrl, u8 opc, u8 sid)
 {
-	struct spmi_pmic_arb *pmic_arb = spmi_controller_get_drvdata(ctrl);
+	struct spmi_pmic_arb_bus *bus = spmi_controller_get_drvdata(ctrl);
+	struct spmi_pmic_arb *pmic_arb = bus->pmic_arb;
 
 	dev_dbg(&ctrl->dev, "cmd op:0x%x sid:%d\n", opc, sid);
 

---
base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
change-id: 20261102-spmi-pmic-arb-cmd-drvdata-fe9a1e308063

Best regards,
-- 

Abel

