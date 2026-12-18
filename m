Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587895;
	b=pJ+0Y224ZHlamRNdeb8HSjD28AsOPdl8JE3kGi8YMIm6Aq92Rgi7WrFZDXRvaxmXG3Ee
	 vUSWiIDONBQHKqFXt03nzMkdTcITkpdi24vPSWiODSx4xu9dBk8FjFRkoLs/ZNEPlbA6+
	 zDsKQ/oEHIwF1s2p1eIMJMXf/H08+UPbgeejYUZQmL/RCBSFE/KrhQT7K3lJ54YtIzmnJ
	 y7SewOCSO5Rl74oaVQzMdv5w0+4LXaY6GeJTD8UX39USx1t6/O25WrwGNZdWplSbzwnej
	 yEDPOPD1+AmOLj6Yi+wh2SW445UxQO4WNgSbY4FC4ajHEf6dNx8ZGk3MlflcoWWeEbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587895;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=cOQ8nAoWY5fey3W+nvk1utk2q+gtJ6p0E4OsmpPy6tU=;
	b=E3oUtTtuVZ1QZ2F0TcVtrEzNdDX25pC5EkulrbPZCwdyquRjkwdFfoO6MmfSXUocekVZ
	 ZIRrtAZiLy7w7d+ocnoumQdB2RSSJZAnemiEhshosQKCj/LHfHPm1zPHHyJeNmdyACOY6
	 Vkxwn3+B2mL4Wsc2ESyL8J2xauf6FYK62cqKN+aNHBOFIczwks3Ns70Vi/H5+hrHcSeai
	 B1p2aYs2zR1RFcjsfZkvaMt5Xr75fAKhCfdpj0WVO8SBLH2wCzdDJpUqBHNFg9f/Ki5dY
	 BuTkCo6y1IhCpZUqUgiozNPQlEB8zvFwC7XfL8IrQt+lofVjAeh3KbBlNoYBpFnIrwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P2i9nLJp;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cbvAJ6nW;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5E0C606A682
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 09:58:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5E0C606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P2i9nLJp;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cbvAJ6nW
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7PrEL2852069
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 09:58:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=cOQ8nAoWY5fey3W+nvk1ut
	k2q+gtJ6p0E4OsmpPy6tU=; b=P2i9nLJptz5+ahnJaaWb6JWFo6HTTy6TwpUTSu
	2WdREuLjP1wiYP/EM0IOfYSvO3bPEJiN+Kou8STxoqLKH/6xXjlTMDMSkgGJVcgA
	DN3t7DDF/RaqJZfzYnk9hlmClPwvz4o9iZWZzPUo0s4y8zyBIqw7HJFd5K/oSemz
	DyyQi4s4ociaAqVk3iU2l1kbZAnBkTMtRAy2pzxRW0BqOFh+nvKFb7RzDdGqLWy1
	37buwmT1O2oc1DIYsQIl4NVYuQMpQal8XW0D64US9ueOxn6Z7ngOK+s4ptO8YM9w
	E574SpQr31hPqQzC/86tnjj64pDRWT1fEWvU82KUzHSEY0Ng==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfb8ug8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 09:58:13 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-949b0d3232fso302437985a.1
        for <linux-arm-msm@vger.kernel.org>; Fri, 18 Dec 2026 01:58:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797587893; x=1798192693; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=cOQ8nAoWY5fey3W+nvk1utk2q+gtJ6p0E4OsmpPy6tU=;
        b=cbvAJ6nWcmP4clDTTCc8qP3RItM3wfWIlUfwQkpvF5FOd5I20aLF5NxwEQFQGlOVxo
         sj2OGpC6zHjZyRh8dGu1h/9CP+IXfKwk9B+BsC0yPGSm5f2KTNKrOeHsbZG6l+G7FAQj
         2y6li5NG1nJuDePQA/9xNK7DuNR0E+kemwRmOU2xx9Et7KUn+thlwbVmklnoyc7B0VQX
         cwMDU9VDqyJ4xIwhMmVCM+NIJeFitdlIHasyL2TxEOJ8p0ZcODwUAkAAVOb6cjjmuopi
         JlQWZe/TQOXAaVZWkUnh9fGHfzLq8TMvZqhREsX7vdUcnloc6ze/z8UzEHCl+QUzfQra
         0bbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797587893; x=1798192693;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=cOQ8nAoWY5fey3W+nvk1utk2q+gtJ6p0E4OsmpPy6tU=;
        b=u0qNA5hxOHErSTZwZ0Q215dMG7PZhZMwiO+JPTdpukSgntgP7wIPv3EOpLgfHp+8tb
         yVJ14rRE3/005O7MaW1UOTZqEmpmGq2yO4DtSvO5pyackFIgk+tJR3WvpI/K6RBIqNZl
         NMkcwevtJ4RSWFeCPxUAhGJNjSp8Tr6nrrqvCaAXyHefSuArmP5l94xZagOHHjs04jsn
         aBwVxc2DX7CQTffG/pqrNpjAcXe4+fEdIZxkqGMg/MhNyLnRx2V/b6RJl7oikb5oZ8An
         m00/CmFhxpz7JeCDMmLP/qSqwFPJvJT5RC0FVuxa51vhKRmGSxP4SWbTMWf3Kz+jkmjl
         MApA==
X-Gm-Message-State: AB4q+uEWmpVyjUUEYlPFOhYUub091jQNoNXcpn+QRboJ7AX0CXGdEbEa
	twd5PH32gq/pVzwjMxhxptSVm25+BQg/NdhiRkpvrJ6sFk/1KOEHs2CmlzKVNoSniRyM+Qnvja7
	rwse3TVC52uxozxbSZeoCna58AtUY+KHwE1EGD9s7jiX+4vqfFRL0+WMtR9DuGdM2MlPE
X-Gm-Gg: AZFdTZfzZqY8edZuUR7iZZ2ZS564lwd8GpergJ2iq4mWJxl4s2W/RFH+GCX6hvAYLrP
	tRSqx2oJUcRQ4CzMIyExTmBdUdtBgNSvwm5PSn9aCNWvXPmr2skadcWKZizqYZ/rDhE+1jK4r7v
	DDfVyXtzGL3vHETGet1Ew7+no2H0zJqhUiyESyObWSTMtvVUyC3uD0XnSgprrRbMlqPS171WWeN
	chgta6Mvjxr9DK4i4c7C2/zpdXuJQlYQgDPwRIiGsAqWEr6fV+WJDYin46Z3iwm6FKNOicdjyYL
	64DqRQU5Aimi3u8yZrYKg0y9mmneTuuATW+bM4qhPrb0kIN16j79BZ9tw3xYHez5tm06gP4w8fg
	67OdO8fP38xHxLFqYTFZdtGwlDqiNKbCqo83FT6CQWkbR9O50igPzS7Qko0hyZaHFnpQTGpmHKB
	z83ECQGri/8kuM
X-Received: by 2002:a05:620a:4005:b0:94e:49e3:a01b with SMTP id af79cd13be357-94f0e97a19amr891789285a.5.1797587892691;
        Fri, 18 Dec 2026 01:58:12 -0800 (PST)
X-Received: by 2002:a05:620a:4005:b0:94e:49e3:a01b with SMTP id af79cd13be357-94f0e97a19amr891786685a.5.1797587892204;
        Fri, 18 Dec 2026 01:58:12 -0800 (PST)
Received: from brgl-qcom.local ([2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ecab643c23sm7349222f8f.12.2026.12.18.01.58.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 01:58:11 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH v3 0/2] misc: fastrpc: hold a user reference for exported
 DMA buffers
Date: Fri, 18 Dec 2026 10:58:07 +0100
Message-Id: <20261218-fastrpc-uaf-v3-0-9715b602b5fd@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAK8DJWsC/23MQQ6CMBCF4auQrh3SzpQSXXkP46KWIk3EYguNh
 nB3CytN2EzyT/K+mUUbnI3sVMws2OSi888cdCiY6fTzbsE1uRlyVAKFhFbHMQwGJt1CVUlUNUn
 FibO8GIJt3XvTLtfcnYujD58NT2L97jtJgAAiJZGMaZSis4+xfE36YXzfl/mwlUv4S9T/BAIHi
 5oL4uoozW2HWJblCww8hrfwAAAA
X-Change-ID: 20261214-fastrpc-uaf-554267346030
To: Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Kumari Pallavi <kumari.pallavi@oss.qualcomm.com>,
        Thierry Escande <thierry.escande@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        stable@vger.kernel.org
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1278;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=+AdMY5TAtVQ5qBoCZOO9Qa+kGJxNSEUbHCgppls/3T4=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrJQOxSgevBngwmdmfoEm/qDmJdAK0pvFrztHzg
 EU1p6jjHOaJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayUDsQAKCRAFnS7L/zaE
 w5B3D/0Qu71HzNrAchlyqMsu5dwAJ9OeDL0Klo7h/F0BKZoAmGPtdn2bakuAh3XTERgnfNptiwX
 AQRpI/oAWn8ZkBsbZmtHXUQXMqClcOU5nWDVl5eyfgLR/GZqpVcpuOm+qZzdsNDqES/EBXI3DhV
 ReUEWz6Nu27Mbkrc7wauPOVaDyL8gSXwROVXqNPQlOpS/CLgi2mYDu6XnAR8H0kakc9oCBfk3DF
 9z24yBX+/Ror43SZk+KoWC2grtBI4eLWEsftU+f/vC4e9dC1dDSzUjITPo8AwH2R1IiF3GGocCg
 gPeIBK0mRIgObrcIErCNNeBrh5MTnp6v/KpEOnmpS9erIfF64DFMszKNsKcZ6D/pPuq3JyfigpF
 YvY7mN9FD6uti3GLS3ALslvWcdEOvmqX34WtKouybxmUaRcg6TA6k51GDPfI/h6uhUid2qK1IHO
 DUGj4NQjqm5Q2wBK/x/VaBVQbmiKKMnUHZmNtftgqYoi0q7GxxlkDjRCJXTs7qXez0Dc6xy87De
 TNTXzBf568MMA1fZ49/nCKGjOy+HZ5JyRKo7Zm+2YLgRNvss8v82mQU7cnAsqTsUPxaeq3K9ji0
 intCYCWTQPfaVXty1Ro05vXwgTNwRkFqdffsPCyFRmcHnwcXg6jqyMtTxE9akb2mg8xCnCf4tv2
 P1tSE4+qS8xWyvw==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-GUID: fuuzFJSUv8WMcRrQb9ZMR2RX_DwX0we1
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX8IRup2Ai0cif
 /OraQD737PKgNcEwkDV++M7y7qiqhX1qzqw6Lt+bahvho/XssTGDYsdJyxFdiyHiv/dB7nz+WvF
 qIwimqS6XZaFJr/j2PPCIzcqA8IAM9s=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzOSBTYWx0ZWRfX32FjTIldjCZk
 VT0dnDLQrWzuMHYhrJdtuRaLdFGIM39H4EYo6bL9YHHmXMYyTBC+mW4W9r8aYO+E2Ru6t6RNLuV
 AaM7WrSNtvqCWXRNLjIUuMSFnf0RNKCTAtFlazn2cowx2kfB9M5z3vIl5kfkm5IMKn7t99GqndU
 3diJ0Nbd4TOY4gNHFMo9hbZpFpEYyKeAvf9DVolsz23sRh5d/AMR3DGoNMwSxeWf8TlxEBQRn5o
 OdeY4Oop7FcrRY8MZvytKUwJ/p5nijSJT6fB7/4A+DGOMyv/pQ9/y+a1zbKZN50r4r6OxJDeH3m
 TtEtrAxlNecZqmkqJnyTuXmEUkRSi8dSJcbFqSgXk87VkkCp2iWtz95zuFAGT6WnYHIMOjdB4oi
 rOblRIH0O7/maHdgQHnocx3sDSsuERQjAqT4NC+F7lW3+nmWBMxUu8bchIMoUn1V+ib34Z+VRfk
 5Wkd6stMGiLwBjEnwpA==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b2503b5 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=HnW26SmT9QO_DAj2Gb8A:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-ORIG-GUID: fuuzFJSUv8WMcRrQb9ZMR2RX_DwX0we1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180039

Fix two lifetime bugs in fastrpc found during the Qualcomm Seca bringup.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
Changes in v3:
- remove the fl field from struct fastrpc_buf as it's no longer used
- Link to v2: https://patch.msgid.link/20261217-fastrpc-uaf-v2-0-e2a0130694cb@oss.qualcomm.com

Changes in v2:
- Don't take a reference to the user for every exported buffer, it
  creates a refcount cycle when the user maps its own exported buffer
  (Sashiko)
- Store the raw DMA API handle in struct fastrpc_buf instead and drop
  fastrpc_ipa_to_dma_addr(), which becomes unused
- Add a patch pinning the module for as long as the fastrpc device file
  is open
- Link to v1: https://patch.msgid.link/20261214-fastrpc-uaf-v1-1-336423ccd663@oss.qualcomm.com

---
Bartosz Golaszewski (2):
      misc: fastrpc: don't dereference the user from dma-buf callbacks
      misc: fastrpc: pin the module while a device file is open

 drivers/misc/fastrpc.c | 26 +++++++++-----------------
 1 file changed, 9 insertions(+), 17 deletions(-)
---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261214-fastrpc-uaf-554267346030

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

