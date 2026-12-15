Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797324431;
	b=FHStWlMPVkwqD6uPgzNTvOgLUS6B92sghVf/Tvf5UGoFymTiFkqxIOQs2cdYecyQfWY8
	 Hwr13FojeDnKg5SU5Wf3XAVmsOVJjQfu8ArmSWQSZXB2vnweAV57QXeLFAUrL0aV8L89G
	 UJbULpckTl2Vp/cVMHm10XlpbW7C0NSS0pPYiyaQVp/1s3d/kvT7/+v4TtqUBgX6DynaJ
	 DCRpNen9xzSB/aeOZc+3zasOhYvYTlKPTKSYODYxU2fJf6h4FyxjvQjAZuKRGjmrvgcxZ
	 rEaruF2mCELYiBtoPkWE6TAKFNBQOXpKVnwP4Y0LnvJ2T25XA3xUJYyHrYsxFf2uCtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797324431;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=u0e1OY1ZqEtCw76RtYXndDRfctp/65cEYJ9oar+NOso=;
	b=NQft7ea/0DKaJD2CO3dU1/CJMS+x5G7D1nAwd9bfG+XISjkkyM9jUyI+RKdEb8nD6za2
	 aIWB2Q2xDHb1wn+wjT1KzTJPRrv03s/1SifcWsfjjoB8wZU6QdLR4OpgboIVCV+ums0Gb
	 +KY3mFuZmIbQeA7CYTGDzakwFCNX+gXz53u4EvE8ahEqaVU0X2C3ao5/mHiq/uai0D5QH
	 wxcKizX6WI1OPyrBfbUxzt6IrPNEcMeq3ymWZnV2wVz8FbMgkusLizK4RBU8mgrwMjegh
	 rBq3ZcVCGOlGB0rgQUeyTf7wZO3hYwp1Iejqlo6FRNivrXSs06yAWW3bkKaNJACxVpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IIffgQ2r;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M+kYZNJ9;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56D13606A321
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 08:47:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56D13606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IIffgQ2r;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=M+kYZNJ9
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF7U2g72433778
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 08:47:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=u0e1OY1ZqEtCw76RtYXndD
	Rfctp/65cEYJ9oar+NOso=; b=IIffgQ2r3N3lP+4AZAuwx9bAwuGCqaE5pUCPAX
	tEzG7q35YTx3bu5pymG8r4NYHNzE0g6IU91isKE1WOl0m/c8mdbeetQYDqxLTQNN
	ppX/a6UlOwTrpAy/y9gri6OM968v+rLeww81mdpAYkg9n8HFNGMAnw9yuWjjFA2T
	LZ/8BX1UZVU3TOEbY72rkDDqXkPEVlB6llqjiNdT4gxnbangmLzNPJfLfCFPgaaI
	cLi70kESrI6jAYdNffiPWGcSxcVGwgvB4ze6mc9R7NXbbxa5Q2SN4wpp36AVvQ8T
	tFZtZNPP1ohL6kfF7An+MWAOuOsx5QIta+PGq4aSgSrsZB2w==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e0abs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 08:47:09 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-923e7acf45aso8027306d6.0
        for <linux-arm-msm@vger.kernel.org>; Tue, 15 Dec 2026 00:47:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797324428; x=1797929228; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=u0e1OY1ZqEtCw76RtYXndDRfctp/65cEYJ9oar+NOso=;
        b=M+kYZNJ9rkhtUyN3B+ymOuRzf6IEISPP8WYJZbYw/n6wsBuHsUkTSBKnBxcwPsw0gq
         FV/BX+WiJyxZFNRKXzq6LXcbtxkIZU2DrEc4rJltVAUnoVTeSv+C0wKKdmqdPvvSitrD
         jo0Ho1M7ZmrMLXBW6r+QeXXsup9Erz1mHW/D4CrxcNQiQw6+YXznUN4rN0+ppOBsF24Y
         8Bim+jxTVL2+J21K7HEZrd83sTgQ34+WfAAZALtD4BlPsmYqE0Xz8mVD0YTDlamMFuok
         RQkv3kcTicbYvbOlaNAOwgWbwoQOKLkjyldmAxfq69yWNPLXMHPNtd8Zrs4Tr6pks5NA
         5RzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797324428; x=1797929228;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=u0e1OY1ZqEtCw76RtYXndDRfctp/65cEYJ9oar+NOso=;
        b=KLvcNWoSJEqUP4K+rJ2ekYzK89qruw9buSSLKzbx1ZZ+FnTP7wL9qLBc8BY3v5CMQt
         n9K0+m9bBgvoYMGpllUJmCtPb6Vt1Mszv7ssjhFx2HVqgASBjh+2aEm54Y2nHSdgJ5XW
         okpkMXt3GVJHvDbYXcjAsWKjezCivEyzOUWyiD7JJ5b7OSJi13v/tOVy+eOCHqRB7xz8
         ZNyh6dimec0DvA4NgZRnAs5PC87SBDkw09xJmL3ZsulMXwGOYRq+wMJoxtAPiiarWGl1
         S3+35mTVCD12aKVrNOaKUPT3iWhgMfyiYDJBBHkMyI99F479OwadgDL2idZN8lLpLSnA
         erVQ==
X-Gm-Message-State: APuU4Z8iSxswZLqkmALq1TLmkx5i8YMc1BqOqexrWDlWU7QQduoUYbUO
	aN8epxNohqOkGx9XbEQTLianf+FdsqJrU5RfgNpSvaV3uyqGsaoZSkwhcpd65+327XW/2mhpFSU
	58nyBnyrlKOeu3i4CCwZK2VwESlc3On4veC7geYgD97NQmEnWUAjRaD+Nl+YOLJ4VQSlw
X-Gm-Gg: AZFdTZdR/nJW3xaX8EYHwtUpA3tkps/lr5psW3CkTDKviW4gNSgJo4ugV/D7AJt7KlC
	i8O/a0lJ68y/3g93Z2AatvuISURWJzG0hOkul/CF706sXBsBO8RVsv/73UnkUhyM78aqevkSGv3
	poo9j5yr9hjjLJDNuMVurdK6OacDlbnpMD02nu5790FNzSnrxiTi7ynhtRcNlURDGyjfhaP08Tb
	x8lgs6HdobcnMBc2NOuL0qZ281ps0vWtA6g7CyOOgUfgpitiW8fem/O7NjV7LGqkt1GwqrRZHk7
	ZR+lOt/tHutLoKMKpCZ+J2UtvjomwK0qNAS6/+ctYlYS594l/DX7l1YTV8XEuiqnIUb9P4spvlx
	EYd/PvCy5SDMifSXYf+CtToHx2FEZ6xYjzrJMVnTZetQzUShSx1Gf9FK0mxQc4MIF3t3pkGfd0Q
	cKco6qCyNq1bHHhZh+E5xtk4tFH9XYE8AiNv0JhsFrA/9XJ9Vhu9BSKML1maQcEcwgvVHU62qWq
	A==
X-Received: by 2002:a05:622a:5e10:b0:55f:47c7:67d0 with SMTP id d75a77b69052e-5602fbe745cmr25279991cf.6.1797324428309;
        Tue, 15 Dec 2026 00:47:08 -0800 (PST)
X-Received: by 2002:a05:622a:5e10:b0:55f:47c7:67d0 with SMTP id d75a77b69052e-5602fbe745cmr25279711cf.6.1797324427867;
        Tue, 15 Dec 2026 00:47:07 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfcacd4sm30824655e9.9.2026.12.15.00.47.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 00:47:06 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH 0/2] clk: qcom: tcsrcc-seca: fix the naming convention
Date: Tue, 15 Dec 2026 09:46:58 +0100
Message-Id: <20261215-seca-tcsrcc-fix-name-v1-0-a2106e51f378@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAIL+IGsC/x2MwQqEMAwFf0VyNmCDivgrsoeSfWoOVmlkEcR/3
 +JxGGZucmSD01jdlPEztz0VCHVFusa0gO1bmKSRPkjo2KGRT/WsyrNdnOIGVkCHuUUj0lJJj4z
 i3u30eZ4/Pn2on2YAAAA=
X-Change-ID: 20261215-seca-tcsrcc-fix-name-ceec8f4e0224
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Tyler Baker <tyler.baker@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1135;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=iOzKECejPPJf/tHqHAsfUpJixu+gnVFxIsfn9zKFr5Q=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrIP6G+qt8LWBEF7Zwk07ergIOqnwDJXbnO0Aae
 tz/B8Qr4meJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayD+hgAKCRAFnS7L/zaE
 w1ucD/9q+TJa/j1xdXGV8hV5sek9+tINdrIdiiR69V0qAa5TXRW8/4gJnPKJgRSF7Fwfz2p9+NG
 moekfYVYw0SvUhvgqPAjd6lf8QOysvJf19ev5gcXBNrU7lPn3o0hz2qsjWBze12kUn0yS9QaSUS
 QczjfxTiCbV+Hzxmkb9+T1lbqtYOmUc2FTKqgo2zEqAoEF324KW8kT3+mMxegbNdkxBqVOXqLdw
 H1BwCJp0paKCxbWwvY/f/2oh5/43O5XGg1Hx+5O9v+2xjY2k0ZaNXLvb0TIcIE/3vOpNszOxdsP
 JtIJ845CYy4OMTXvz8J6ag159RcYnxAOB5znZz7VbaooBzu5tJ5vIABbXnLG2Km1laj6xlELnni
 hTW6NLU5KRqa72UfgvPdFwNjNwzQOH4vgo8C9pjM0CnhLQ5lXs07UFOHirPZkhMWf5qcQ+MQ/W2
 CvcyZB5A0WhIJARd8ZLk6gWsqS0y4UVhekW9mAi751ftHEkzqmrmnaBL9rRO1pcLi6G1srojhPM
 4G2cSD1eUuP3Ll7izo6QqAnUpNRxtH4zWpzpJO+DdZCAjlJvZwGnj10iwsXR+b+McAixVoXauwq
 P15/nsxcMHOkDk4BZMVtfVRQVnyyKKaKwC07QOC+fNmNMSLxaF65eKZvebbw1gRAKbgHKOnM8nK
 9MupYOzUl8L1zNw==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNCBTYWx0ZWRfX4t1Jj1hvecEs
 ryBpONDPNCTYAgk5c+oT1ea92vS3HialIWp3+uTmlU8s9TTQtxY22skoGiSjmx0HCcLCOdG8Pal
 /eC4jM9+shxnqRAf6AiAVmfpg1C5oEQ=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b20fe8d cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=bqLESdKpVU5AfTaLRPIA:9 a=QEXdDO2ut3YA:10 a=pJ04lnu7RYOZP9TFuWaZ:22
X-Proofpoint-ORIG-GUID: aczJ7KQsF5w_iaim49iYqK5Dyg87I0wC
X-Proofpoint-GUID: aczJ7KQsF5w_iaim49iYqK5Dyg87I0wC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNCBTYWx0ZWRfX//hy0FUOOGda
 YyhJNtYdAVvmy4lcbiZMfLFVAHExiTTUhPvdJ8gaiGTBmVuaitwJZHDU7wlc+5jNQDbTo/eW4O9
 5tDVq9LRtt9en9/148pTXWAQsZK1H9HjcBy2Ph0FGC564C1YawLgyU8A0ur+BIyed/nMFwMHPL1
 FrZO4GUs/xOwdKzBV54odai6G2TR1nhRAIqeuDrp52XYbdxlOZkhnNJwVwGxPdzasnFBIoe4kuT
 ckm926XB5FKw/P6/khFoONQq8SACufWiPNnux2v/EncnJjiObvZMmH/RYg0Gb0b38WJuAPlqgdl
 l0uIWWgsXIqSx6l5/3RSGZwXqzWTle85UU4Ldx/+ifq7BYUPS2fSLMzh/I8QDefkE2brcp3zGFF
 OSIUBfLq034oefWn0l0h6xDtKwxdJU9CiD6aXDvVrhPENGWHnUoptcG+xDd0urLNIfZ2LNX6JmF
 jTtM9VZjyvyFOc3EF0w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150034

My brain must have done a silly when sending the clock drivers and
neither human nor clanker reviewers noticed: on nord the TCSR clock
controller uses the "qcom,nord-tcsrcc" compatible while "qcom,nord-tcsr"
is used for the syscon provided to the SCM driver.

The offending changes were queued for v7.5 but aren't in any release yet
so there's time to fix it. This series fixes the compatible in the DT
bindings and the clock driver and must go into v7.5.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
Bartosz Golaszewski (2):
      dt-bindings: clock: qcom: rename the Seca TCSR clock controller compatible
      clk: qcom: tcsrcc-seca: rename the compatible to qcom,seca-tcsrcc

 .../bindings/clock/{qcom,seca-tcsr.yaml => qcom,seca-tcsrcc.yaml}   | 6 +++---
 drivers/clk/qcom/tcsrcc-seca.c                                      | 2 +-
 2 files changed, 4 insertions(+), 4 deletions(-)
---
base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
change-id: 20261215-seca-tcsrcc-fix-name-ceec8f4e0224

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

